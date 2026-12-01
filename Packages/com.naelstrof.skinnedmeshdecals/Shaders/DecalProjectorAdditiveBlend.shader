// Made with Amplify Shader Editor v1.9.9.15
// Available at the Unity Asset Store - http://u3d.as/y3X 
Shader "Naelstrof/DecalProjectorAdditiveBlend"
{
	Properties
	{
		[Toggle( _BACKFACECULLING_ON )] _BACKFACECULLING( "BACKFACECULLING", Float ) = 1
		_MainTex( "MainTex", 2D ) = "white" {}
		[HDR] _Color( "Color", Color ) = ( 1, 1, 1, 1 )

	}
	
	SubShader
	{
		
		
		Tags { "RenderType"="Opaque" }
	LOD 100

		CGINCLUDE
		#pragma target 3.0
		ENDCG
		Blend One One
		AlphaToMask Off
		Cull Off
		ColorMask RGBA
		ZWrite Off
		ZClip True
		ZTest Always
		
		
		
		Pass
		{
			Name "Unlit"
			Tags { "LightMode"="ForwardBase" }
			Conservative False

			HLSLPROGRAM

			#define ASE_ABSOLUTE_VERTEX_POS 1
			#define ASE_VERSION 19915


			#pragma vertex vert
			#pragma fragment frag
			#include "UnityCG.cginc"
			#define ASE_NEEDS_TEXTURE_COORDINATES1
			#define ASE_NEEDS_VERT_POSITION
			#pragma multi_compile_local _ _BACKFACECULLING_ON


			struct appdata
			{
				float4 vertex : POSITION;
				float4 color : COLOR;
				float4 ase_texcoord1 : TEXCOORD1;
				float3 ase_normal : NORMAL;
			};
			
			struct v2f
			{
				float4 vertex : SV_POSITION;
#ifdef ASE_NEEDS_FRAG_WORLD_POSITION
				float3 worldPos : TEXCOORD0;
#endif
				float4 ase_texcoord1 : TEXCOORD1;
			};

			uniform float4 _Color;
			uniform sampler2D _MainTex;

			
			v2f vert(appdata v )
			{
				v2f o;
				float2 texCoord10_g2 = v.ase_texcoord1.xy * float2( 1,1 ) + float2( 0,0 );
				float2 break14_g2 = texCoord10_g2;
				float2 appendResult21_g2 = (float2(break14_g2.x , ( 1.0 - break14_g2.y )));
				#ifdef UNITY_UV_STARTS_AT_TOP
				float2 staticSwitch23_g2 = texCoord10_g2;
				#else
				float2 staticSwitch23_g2 = appendResult21_g2;
				#endif
				float4 objectToClip33_g2 = UnityObjectToClipPos( v.vertex.xyz );
				float3 appendResult26_g2 = (float3(staticSwitch23_g2 , objectToClip33_g2.z));
				
				float2 vertexToFrag5_g2 = ( ( (objectToClip33_g2).xy * float2( 0.5,0.5 ) ) + float2( 0.5,0.5 ) );
				o.ase_texcoord1.xy = vertexToFrag5_g2;
				float3 objectToClipDir39_g2 = normalize( mul( UNITY_MATRIX_VP, mul( unity_ObjectToWorld, float4( v.ase_normal, 0.0 ) ) ).xyz );
				float dotResult9_g2 = dot( objectToClipDir39_g2 , float3( 0, 0, 1 ) );
				float staticSwitch42_g2 = ( float )0;
				#ifdef UNITY_UV_STARTS_AT_TOP
				{
					staticSwitch42_g2 = dotResult9_g2;
				}
				#else
				{
					staticSwitch42_g2 = -dotResult9_g2;
				}
				#endif
				float smoothstepResult1_g3 = smoothstep( -0.1 , 0.1 , staticSwitch42_g2);
				float vertexToFrag18_g2 = smoothstepResult1_g3;
				o.ase_texcoord1.z = vertexToFrag18_g2;
				
				
				//setting value to unused interpolator channels and avoid initialization warnings
				o.ase_texcoord1.w = 0;
				float3 vertexValue = float3(0.0, 0.0, 0.0);
				#if ASE_ABSOLUTE_VERTEX_POS
					vertexValue = v.vertex.xyz;
				#endif
				vertexValue = ( ( appendResult26_g2 * float3( 2,-2,1 ) ) + float3( -1,1,0 ) );
				o.vertex = float4(vertexValue.xyz, 1.0);

#ifdef ASE_NEEDS_FRAG_WORLD_POSITION
				o.worldPos = mul(unity_ObjectToWorld, v.vertex).xyz;
#endif
				return o;
			}
			
			float4 frag(v2f i ) : SV_Target
			{
#ifdef ASE_NEEDS_FRAG_WORLD_POSITION
				float3 WorldPosition = i.worldPos;
#endif
				float2 vertexToFrag5_g2 = i.ase_texcoord1.xy;
				float2 break6_g2 = vertexToFrag5_g2;
				float2 appendResult13_g2 = (float2(break6_g2.x , ( 1.0 - break6_g2.y )));
				#ifdef UNITY_UV_STARTS_AT_TOP
				float2 staticSwitch16_g2 = vertexToFrag5_g2;
				#else
				float2 staticSwitch16_g2 = appendResult13_g2;
				#endif
				float vertexToFrag18_g2 = i.ase_texcoord1.z;
				#ifdef _BACKFACECULLING_ON
				float staticSwitch28_g2 = vertexToFrag18_g2;
				#else
				float staticSwitch28_g2 = 1.0;
				#endif
				
				
				float4 finalColor = ( _Color * saturate( tex2Dlod( _MainTex, float4( staticSwitch16_g2, 0, 0.0) ) ) * staticSwitch28_g2 );
				return finalColor;
			}

			ENDHLSL
		}
	}
	CustomEditor "AmplifyShaderEditor.MaterialInspector"
	
	Fallback Off
}/*ASEBEGIN
Version=19915
{"type":"AmplifyShaderEditor.TexturePropertyNode, AmplifyShaderEditor","id":108,"pos":[368,-128],"params":["Inherit","True","Property","_MainTex","MainTex","2","0","Create","True","0","0","0","False","0","False","","None","None","False","white","Auto","Texture2D","False","-1","0","2","SAMPLER2D","0","SAMPLERSTATE","1"]}
{"type":"AmplifyShaderEditor.ColorNode, AmplifyShaderEditor","id":109,"pos":[654.8534,-317.6597],"params":["Inherit","False","Property","_Color","Color","3","1","[HDR]","Create","True","0","0","0","False","0","False","Object","-1","","1,1,1,1","1,1,1,1","True","True","0","6","COLOR","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4","FLOAT3","5"]}
{"type":"AmplifyShaderEditor.FunctionNode, AmplifyShaderEditor","id":114,"pos":[640,-128],"params":["Inherit","False","ProjectDecal","0","","2","66b18916e8faf2e499cabbb30e9dd724","0","1","34","SAMPLER2D","0","False","3","FLOAT","43","COLOR","0","FLOAT3","32"]}
{"type":"AmplifyShaderEditor.SimpleMultiplyOpNode, AmplifyShaderEditor","id":110,"pos":[976,-288],"params":["Inherit","False","3","3","0","COLOR","0,0,0,0","False","1","COLOR","0,0,0,0","False","2","FLOAT","0","False","1","COLOR","0"]}
{"type":"AmplifyShaderEditor.TemplateMultiPassMasterNode, AmplifyShaderEditor","id":42,"pos":[1200,-144],"params":["Float","False","True","-1","2","AmplifyShaderEditor.MaterialInspector","100","12","Naelstrof/DecalProjectorAdditiveBlend","928f6a5fbd2e6444ea9bb91fa46f1aa9","True","Unlit","0","0","Unlit","2","True","True","4","1","False","","1","False","","0","1","False","","10","False","","True","0","False","","0","False","","False","False","False","False","False","False","False","False","False","True","0","False","","True","True","2","False","","False","True","True","True","True","True","0","False","","False","False","False","False","False","False","False","True","False","255","False","","255","False","","255","False","","7","False","","1","False","","1","False","","1","False","","7","False","","1","False","","1","False","","1","False","","False","True","2","False","","True","7","False","","True","False","0","False","","0","False","","True","1","False","","True","1","RenderType=Opaque=RenderType","True","2","False","0","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","True","1","LightMode=ForwardBase","False","False","0","True","0","False","","","0","0","Standard","1","Vertex Position","0","0","0","1","Unlit","True","False","","False","0"]}
{"wire":[114,34,108,0]}
{"wire":[110,0,109,0]}
{"wire":[110,1,114,0]}
{"wire":[110,2,114,43]}
{"wire":[42,0,110,0]}
{"wire":[42,1,114,32]}
ASEEND*/
//CHKSM=87D7E97EAB12B2188795C69126C6026A63755678