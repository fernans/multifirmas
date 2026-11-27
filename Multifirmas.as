package  {
	
	import flash.display.MovieClip;
	import flash.events.Event;
	import flash.net.URLLoader;
	import flash.net.URLRequest;
	import flash.xml.XMLDocument;
	import flash.xml.XMLNode;
	import flash.events.IOErrorEvent;
	import com.greensock.TweenNano;
	import flash.display.Loader;
	import flash.display.LoaderInfo;
	import flash.display.DisplayObject;
	import flash.events.KeyboardEvent;
	import flash.ui.Keyboard;
	import flash.ui.Mouse;
	import flash.system.Capabilities;
	import flash.display.StageAlign;
	import flash.display.StageScaleMode;
	import flash.display.StageDisplayState;
	import flash.geom.Point;
	import flash.display.Bitmap;
	
	public class Multifirmas extends MovieClip {
		
		public var MODOJEFES:Boolean=false;
		
		public var server:String=null;
		public var display:String=null;
		public var firmasUrl:String=null;
		public var reqUrl:URLRequest=null;
		public var req:URLLoader=new URLLoader();
		public var filelist:Array=null;
		public var cadencia:Number=1;
		
		public var WTOTAL:Number=8;
		public var HTOTAL:Number=16;
		public var WSTEP:Number=160; // mitad 320
		public var HSTEP:Number=90; // mitad 180
		public var SCALE:Number=0.5*0.74;
		//public var TOTFIRMAS:Number=;8*8*2; // 4*4*2; //4-ancho 4-alto 2-pantallas
		public var limpiando:Boolean=false;
		
		public var historico:Array=new Array();
		public var indexHistorico:Number=0;
		public var huecos:Array=new Array();
		public var actuales:Array=null;
		
		public var lanzandoFlag:Boolean=false;
		public var modoRepeticion:Boolean=false;
		public var indexRepeticion:Number=0;
		
		public function Multifirmas() {
			// constructor code
			addEventListener(Event.ADDED_TO_STAGE, init);
		}
		
		public function init(e:Event=null) {
			removeEventListener(Event.ADDED_TO_STAGE, init);
			var config:URLLoader=new URLLoader();
			config.addEventListener(Event.COMPLETE, parseConfig);
			config.load(new URLRequest("config.xml"));
			
			stage.align=StageAlign.TOP;
			stage.scaleMode=StageScaleMode.SHOW_ALL;
			//stage.displayState=StageDisplayState.FULL_SCREEN_INTERACTIVE;
			stage.nativeWindow.x=0;
			stage.nativeWindow.y=0;
			if (!Capabilities.isDebugger) Mouse.hide();
			
			stage.addEventListener(KeyboardEvent.KEY_DOWN, tecla);
			Mouse.hide();
		}
		
		public function tecla(e:KeyboardEvent) {
			if (e.keyCode==Keyboard.ESCAPE) {
				stage.nativeWindow.close();
			}
			if (e.keyCode==Keyboard.BACKSPACE) {
				// borrar pantalla
				this.removeChildren(); // todos
				actuales=null;
				crearHuecos(); // prepara nuevos huecos disponibles para aleatorio
			}
			if (e.keyCode==Keyboard.R) {
				// repeticion
				this.indexRepeticion=0;
				this.modoRepeticion=true;
				if (!this.lanzandoFlag) lanzaFirma();
			}
			if (e.keyCode==Keyboard.D) {
				// volver a modo directo
				if (this.MODOJEFES) { // olvidar historico si volvemos a directo
					this.indexHistorico=0;
					this.historico=new Array();
					crearHuecos();
				}
				this.modoRepeticion=false;
				if (!this.lanzandoFlag) lanzaFirma();
			}
		}
		
		public function parseConfig(e:Event) {
			var config:URLLoader=(e.target as URLLoader);
			if (config!=null) {
				var doc:XMLDocument=new XMLDocument(config.data);
				if (doc!=null) {
					var node:XMLNode=doc.firstChild;
					while (node!=null) {
						if (node.localName!=null) {
							if (node.localName.toLocaleLowerCase()=="config") {
								node=node.firstChild;
							} else if (node.localName.toLocaleLowerCase()=="server") {
								if (node.attributes.url!=null) server=node.attributes.url;
							} else if (node.localName.toLocaleLowerCase()=="display") {								
								if (node.attributes.id!=null) display=node.attributes.id;
								if (node.attributes.fps!=null) {
									var f:Number=Number(node.attributes.fps);
									if (isNaN(f) || f==0) f=1;
									cadencia=1/f; // pausa entre lanzamiento de firmas
								}
								if (node.attributes.jefe=="true".toLocaleLowerCase()) this.MODOJEFES=true;
							} else if (node.localName.toLocaleLowerCase()=="firmas") {								
								if (node.attributes.url!=null) firmasUrl=node.attributes.url;
							}
						}
						if (node!=null)	node=node.nextSibling;
					}
				}
			}
			if (server!=null && display!=null && firmasUrl!=null) {
				// comenzar a mostrar firmas
				if (this.MODOJEFES) {
					reqUrl=new URLRequest(server+"?display="+display+"&jefe=true");
					WTOTAL=1;
					HTOTAL=1;
					WSTEP=stage.stageWidth/WTOTAL;
					HSTEP=stage.stageHeight/HTOTAL;
					SCALE=2; // 640x360 -> 1280x720
				} else {
					reqUrl=new URLRequest(server+"?display="+display);
				}
				req.addEventListener(Event.COMPLETE, receiveList);
				req.addEventListener(IOErrorEvent.IO_ERROR, errorList);
				crearHuecos();
				// comenzar a pedir
				requestList();
			}
		}
		
		public function crearHuecos() {
			if (actuales==null) {
				actuales=new Array();
				for (var aw:int=0;aw<WTOTAL;aw++) {
					var alturas:Array=new Array();
					for (var ah:int=0;ah<HTOTAL;ah++) {
						alturas.push(null);
					}
					actuales.push(alturas);
				}
			}
			huecos=new Array();
			// generar los huecos disponibles
			for (var h:int=0;h<HTOTAL;h++) {
				for (var w:int=0;w<WTOTAL;w++) {
					var hueco:Object=new Object();
					hueco.x=w;
					hueco.y=h;
					huecos.push(hueco);
				}
			}
		}
		
		public function errorList(e:IOErrorEvent) {
			//trace(e.errorID+" : "+e.text);
			// esperar 1 segundo, e intentar de nuevo
			TweenNano.delayedCall(1,requestList);
		}
		
		public function requestList() {
			req.load(reqUrl);
		}
		
		public function receiveList(e:Event) {
			filelist=(JSON.parse(req.data) as Array);
			trace(filelist.length);
			trace(filelist);
			// iniciar lanzamiento de firmas
			lanzaFirma();
		}
		
		public function lanzaFirma() {
			lanzandoFlag=true;
			if (filelist.length==0 && !modoRepeticion) {
				// esperar "cadencia" seg. y recargar lista
				TweenNano.delayedCall(cadencia,requestList);
				return;
			} else {
				var firma:String;
				var hueco:Object;
				if (modoRepeticion) {
					if (indexRepeticion>=historico.length) {
						lanzandoFlag=false;
						return; // fin de la repeticion
					}
					hueco=historico[indexRepeticion];
					firma=hueco.firma;
					indexRepeticion++;
				} else firma=filelist.shift();
				// lanzar la firma
				var lc:Loader=new Loader();
				lc.contentLoaderInfo.addEventListener(Event.COMPLETE, firmaLoaded);
				// posicionando
				if (!modoRepeticion) {
					// seleccionar destino nuevo
					if (huecos.length>0) hueco=huecos.splice(Math.floor(Math.random()*huecos.length),1)[0];
					else {
						// repetir posiciones del historico
						//hueco=historico.shift();
						hueco=historico[indexHistorico];
						indexHistorico++;
						if (indexHistorico>=historico.length) indexHistorico=0;
						if (hueco==null) return;
					}
				} else {
					// hueco ya seleccionado (del historico por indexRepeticion)
				}
				lc.x=hueco.x*WSTEP;
				lc.y=hueco.y*HSTEP;
				this.addChild(lc);
				
				if (!modoRepeticion) {
					// almacenar historico
					var hist:Object=new Object();
					hist.x=hueco.x;
					hist.y=hueco.y;
					hist.firma=firma;
					historico.push(hist);
				}
				// comprobar anterior (para eliminar)
					var old:DisplayObject=actuales[hueco.x][hueco.y];
					// guardar referencia del lc actual (para posterior eliminacion)
					actuales[hueco.x][hueco.y]=lc;
				// eliminar anterior (despacio)
				if (old!=null) {
					trace("eliminando..."+hueco.x+","+hueco.y);
					TweenNano.to(old,1,{alpha:0, onComplete:removeOld, onCompleteParams:[old]});
				}
				// cargar nuevo (con espera?)
				TweenNano.delayedCall(((old!=null)?1:0),cargarNew,[lc,firma]);
			}
			if (!this.MODOJEFES) {  // jefes solo 1 firma
				// lanza siguiente firma en (1/cadencia) segundos
				TweenNano.delayedCall(cadencia,lanzaFirma);
			} else {
				lanzandoFlag=false;
			}
		}
		public function cargarNew(who:Loader, f:String) {
			who.load(new URLRequest(firmasUrl+"/"+f));
		}
		public function removeOld(who:DisplayObject) {
			this.removeChild(who);
			trace("eliminado.");
		}
		
		public function firmaLoaded(e:Event) {
			var li:LoaderInfo=(e.target as LoaderInfo);
			if (li!=null) {
				var lc:DisplayObject=li.content;
				if (lc!=null) {
					(lc as Bitmap).smoothing=true;
					lc.alpha=0;
					lc.scaleX=lc.scaleY=SCALE;
					//lc.scaleX=lc.scaleY=0.5;
					TweenNano.to(lc,1.5,{alpha:1});
				}
			}
		}
		
	}
	
}
