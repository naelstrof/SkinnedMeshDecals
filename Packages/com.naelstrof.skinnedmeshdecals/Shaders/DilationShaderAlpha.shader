// Made with Amplify Shader Editor v1.9.9.15
// Available at the Unity Asset Store - http://u3d.as/y3X 
Shader "Hidden/Naelstrof/DilationShaderAlpha"
{
	Properties
	{
		_MainTex ( "Screen", 2D ) = "black" {}
		
	}

	SubShader
	{
		LOD 0

		

		ZTest Always
		Cull Off
		ZWrite Off

		
		Pass
		{
			CGPROGRAM

			#define ASE_VERSION 19915


			#pragma vertex vert_img_custom
			#pragma fragment frag
			#pragma target 3.5
			#include "UnityCG.cginc"
			#define ASE_NEEDS_TEXTURE_COORDINATES0
			#define ASE_NEEDS_FRAG_TEXTURE_COORDINATES0


			struct appdata_img_custom
			{
				float4 vertex : POSITION;
				half2 texcoord : TEXCOORD0;
				
			};

			struct v2f_img_custom
			{
				float4 pos : SV_POSITION;
				half2 uv   : TEXCOORD0;
				half2 stereoUV : TEXCOORD2;
		#if UNITY_UV_STARTS_AT_TOP
				half4 uv2 : TEXCOORD1;
				half4 stereoUV2 : TEXCOORD3;
		#endif
				
			};

			uniform sampler2D _MainTex;
			uniform half4 _MainTex_TexelSize;
			uniform half4 _MainTex_ST;

			float4 DilateSample3( float texelDist, float2 uv, sampler2D tex, float2 texTexelSize )
			{
				float2 offsets[8] = {float2(-texelDist, 0), float2(texelDist,0),
					float2(0, texelDist), float2(0,-texelDist),
					float2(-texelDist, texelDist), float2(texelDist,texelDist),
					float2(texelDist, -texelDist), float2(-texelDist,-texelDist)};
				float4 sample = tex2D(tex, uv);
				float maxAlpha = sample.a;
				float3 totalColor = sample.rgb * sample.a;
				float totalAlpha = 0;
				for(int i=0;i<8;i++)
				{
					float2 curUV = uv + offsets[i]*texTexelSize.xy;
					float4 offsetSample = tex2D(tex, curUV);
					totalAlpha += offsetSample.a;
					totalColor += offsetSample.rgb * offsetSample.a;
					maxAlpha = max(offsetSample.a, maxAlpha);
				}
				return float4(totalColor/totalAlpha, maxAlpha);
			}
			


			v2f_img_custom vert_img_custom ( appdata_img_custom v  )
			{
				v2f_img_custom o;
				
				o.pos = UnityObjectToClipPos( v.vertex );
				o.uv = float4( v.texcoord.xy, 1, 1 );

				#if UNITY_UV_STARTS_AT_TOP
					o.uv2 = float4( v.texcoord.xy, 1, 1 );
					o.stereoUV2 = UnityStereoScreenSpaceUVAdjust ( o.uv2, _MainTex_ST );

					if ( _MainTex_TexelSize.y < 0.0 )
						o.uv.y = 1.0 - o.uv.y;
				#endif
				o.stereoUV = UnityStereoScreenSpaceUVAdjust ( o.uv, _MainTex_ST );
				return o;
			}

			half4 frag ( v2f_img_custom i ) : SV_Target
			{
				#ifdef UNITY_UV_STARTS_AT_TOP
					half2 uv = i.uv2;
					half2 stereoUV = i.stereoUV2;
				#else
					half2 uv = i.uv;
					half2 stereoUV = i.stereoUV;
				#endif

				half4 finalColor;

				// ase common template code
				float texelDist3 = 1.0;
				float2 texCoord5 = i.uv.xy * float2( 1,1 ) + float2( 0,0 );
				float2 uv3 = texCoord5;
				sampler2D tex3 = _MainTex;
				float2 appendResult7 = (float2(_MainTex_TexelSize.x , _MainTex_TexelSize.y));
				float2 texTexelSize3 = appendResult7;
				float4 localDilateSample3 = DilateSample3( texelDist3 , uv3 , tex3 , texTexelSize3 );
				

				finalColor = localDilateSample3;

				return finalColor;
			}
			ENDCG
		}
	}
	CustomEditor "AmplifyShaderEditor.MaterialInspector"
	
	Fallback Off
}
/*ASEBEGIN
Version=19915
{"type":"AmplifyShaderEditor.TexelSizeNode, AmplifyShaderEditor","id":6,"pos":[-621.5676,200.8369],"params":["Inherit","False","-1","Fetch","","1","0","SAMPLER2D","","False","5","FLOAT4","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4"]}
{"type":"AmplifyShaderEditor.RangedFloatNode, AmplifyShaderEditor","id":4,"pos":[-477.2756,-130.8202],"params":["Inherit","False","Constant","_Float0","Float 0","1","0","Create","True","0","0","0","False","0","False","Object","-1","","1","0","0","0","0","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.TextureCoordinatesNode, AmplifyShaderEditor","id":5,"pos":[-787.266,-130.405],"params":["Inherit","False","0","-1","2","","3","2","SAMPLER2D","","False","0","FLOAT2","1,1","False","1","FLOAT2","0,0","False","5","FLOAT2","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4"]}
{"type":"AmplifyShaderEditor.DynamicAppendNode, AmplifyShaderEditor","id":7,"pos":[-379.5673,264.837],"params":["Inherit","False","FLOAT2","4","0","FLOAT","0","False","1","FLOAT","0","False","2","FLOAT","0","False","3","FLOAT","0","False","1","FLOAT2","0"]}
{"type":"AmplifyShaderEditor.TemplateShaderPropertyNode, AmplifyShaderEditor","id":10,"pos":[-960,64],"params":["Inherit","False","0","0","_MainTex","Shader","False","0","5","SAMPLER2D","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4"]}
{"type":"AmplifyShaderEditor.CustomExpressionNode, AmplifyShaderEditor","id":3,"pos":[-308.6451,-0.6990496],"params":["Inherit","False","float2 offsets[8] = {float2(-texelDist, 0), float2(texelDist,0),\nfloat2(0, texelDist), float2(0,-texelDist),\nfloat2(-texelDist, texelDist), float2(texelDist,texelDist),\nfloat2(texelDist, -texelDist), float2(-texelDist,-texelDist)};\nfloat4 sample = tex2D(tex, uv);\nfloat maxAlpha = sample.a;\nfloat3 totalColor = sample.rgb * sample.a;\nfloat totalAlpha = 0;\n\nfor(int i=0;i<8;i++)\n {\n\tfloat2 curUV = uv + offsets[i]*texTexelSize.xy;\n\tfloat4 offsetSample = tex2D(tex, curUV);\n\ttotalAlpha += offsetSample.a;\n\ttotalColor += offsetSample.rgb * offsetSample.a;\n\tmaxAlpha = max(offsetSample.a, maxAlpha);\n}\nreturn float4(totalColor/totalAlpha, maxAlpha);","4","Create","4","True","texelDist","FLOAT","1","In","","Inherit","False","True","uv","FLOAT2","0,0","In","","Inherit","False","True","tex","SAMPLER2D","","In","","Inherit","False","True","texTexelSize","FLOAT2","0,0","In","","Inherit","False","DilateSample","True","False","0","","False","","4","0","FLOAT","1","False","1","FLOAT2","0,0","False","2","SAMPLER2D","","False","3","FLOAT2","0,0","False","1","FLOAT4","0"]}
{"type":"AmplifyShaderEditor.TemplateMultiPassMasterNode, AmplifyShaderEditor","id":9,"pos":[0,0],"params":["Float","False","True","-1","3","AmplifyShaderEditor.MaterialInspector","0","2","Hidden/Naelstrof/DilationShaderAlpha","c71b220b631b6344493ea3cf87110c93","True","SubShader 0 Pass 0","0","0","SubShader 0 Pass 0","1","False","False","False","False","False","False","False","False","False","False","False","False","False","False","True","2","False","","False","False","False","False","False","False","False","False","False","False","False","True","2","False","","True","7","False","","False","False","True","0","False","False","0","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","True","3","False","0","False","","0","0","Standard","0","0","1","SubShader 0 Pass 0","True","False","","False","0"]}
{"wire":[6,0,10,0]}
{"wire":[7,0,6,1]}
{"wire":[7,1,6,2]}
{"wire":[3,0,4,0]}
{"wire":[3,1,5,0]}
{"wire":[3,2,10,0]}
{"wire":[3,3,7,0]}
{"wire":[9,0,3,0]}
ASEEND*/
//CHKSM=B8456229E54DA595C71BB204E3501E21E97C1C50