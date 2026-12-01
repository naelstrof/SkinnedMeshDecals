// Made with Amplify Shader Editor v1.9.9.15
// Available at the Unity Asset Store - http://u3d.as/y3X 
Shader "Naelstrof/SphereProjectorSubtractiveBlend"
{
	Properties
	{
		[Toggle( _BACKFACECULLING_ON )] _BACKFACECULLING( "BACKFACECULLING", Float ) = 1
		_Power( "Power", Float ) = 1
		[HDR] _Color( "Color", Color ) = ( 1, 1, 1, 1 )

	}
	
	SubShader
	{
		
		
		Tags { "RenderType"="Opaque" }
	LOD 100

		CGINCLUDE
		#pragma target 3.0
		ENDCG
		Blend One One, One One
		BlendOp RevSub, RevSub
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
				float4 ase_texcoord2 : TEXCOORD2;
			};

			uniform float4 _Color;
			uniform float _Power;

			
			v2f vert(appdata v )
			{
				v2f o;
				float2 texCoord14_g1 = v.ase_texcoord1.xy * float2( 1,1 ) + float2( 0,0 );
				float2 break17_g1 = texCoord14_g1;
				float2 appendResult24_g1 = (float2(break17_g1.x , ( 1.0 - break17_g1.y )));
				#ifdef UNITY_UV_STARTS_AT_TOP
				float2 staticSwitch30_g1 = texCoord14_g1;
				#else
				float2 staticSwitch30_g1 = appendResult24_g1;
				#endif
				float4 objectToClip2_g1 = UnityObjectToClipPos( v.vertex.xyz );
				float3 appendResult32_g1 = (float3(staticSwitch30_g1 , objectToClip2_g1.z));
				
				float3 objectToClipDir41_g1 = normalize( mul( UNITY_MATRIX_VP, mul( unity_ObjectToWorld, float4( v.ase_normal, 0.0 ) ) ).xyz );
				float dotResult44_g1 = dot( objectToClipDir41_g1 , float3( 0, 0, 1 ) );
				float staticSwitch43_g1 = ( float )0;
				#ifdef UNITY_UV_STARTS_AT_TOP
				{
					staticSwitch43_g1 = dotResult44_g1;
				}
				#else
				{
					staticSwitch43_g1 = -dotResult44_g1;
				}
				#endif
				float smoothstepResult1_g2 = smoothstep( -0.1 , 0.1 , staticSwitch43_g1);
				float vertexToFrag26_g1 = smoothstepResult1_g2;
				o.ase_texcoord2.x = vertexToFrag26_g1;
				
				o.ase_texcoord1 = v.vertex;
				
				//setting value to unused interpolator channels and avoid initialization warnings
				o.ase_texcoord2.yzw = 0;
				float3 vertexValue = float3(0.0, 0.0, 0.0);
				#if ASE_ABSOLUTE_VERTEX_POS
					vertexValue = v.vertex.xyz;
				#endif
				vertexValue = ( ( appendResult32_g1 * float3( 2,-2,1 ) ) + float3( -1,1,0 ) );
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
				float4 objectToClip2_g1 = UnityObjectToClipPos( i.ase_texcoord1.xyz );
				float3 temp_output_49_0_g1 = (objectToClip2_g1).xyz;
				#ifdef UNITY_UV_STARTS_AT_TOP
				float3 staticSwitch9_g1 = ( ( ( temp_output_49_0_g1 / objectToClip2_g1.w ) - float3( 0,0,0.5 ) ) * float3( 1, 1, 2 ) );
				#else
				float3 staticSwitch9_g1 = temp_output_49_0_g1;
				#endif
				float temp_output_27_0_g1 = saturate( pow( saturate( ( 1.0 - distance( float3( 0, 0, 0 ) , (staticSwitch9_g1).xyz ) ) ) , _Power ) );
				float vertexToFrag26_g1 = i.ase_texcoord2.x;
				#ifdef _BACKFACECULLING_ON
				float staticSwitch33_g1 = ( temp_output_27_0_g1 * vertexToFrag26_g1 );
				#else
				float staticSwitch33_g1 = temp_output_27_0_g1;
				#endif
				float temp_output_150_0 = saturate( staticSwitch33_g1 );
				
				
				float4 finalColor = ( _Color * ( _Color.a * temp_output_150_0 ) );
				return finalColor;
			}

			ENDHLSL
		}
	}
	CustomEditor "AmplifyShaderEditor.MaterialInspector"
	
	Fallback Off
}/*ASEBEGIN
Version=19915
{"type":"AmplifyShaderEditor.FunctionNode, AmplifyShaderEditor","id":150,"pos":[608,-56],"params":["Inherit","False","ProjectDecalSphere","0","","1","0210e53a33ec5d2438280b488af95eff","0","0","2","FLOAT","0","FLOAT3","38"]}
{"type":"AmplifyShaderEditor.ColorNode, AmplifyShaderEditor","id":144,"pos":[352,-304],"params":["Inherit","False","Property","_Color","Color","3","1","[HDR]","Create","True","0","0","0","False","0","False","Object","-1","","1,1,1,1","1,1,1,1","True","True","0","6","COLOR","0","FLOAT","1","FLOAT","2","FLOAT","3","FLOAT","4","FLOAT3","5"]}
{"type":"AmplifyShaderEditor.SimpleMultiplyOpNode, AmplifyShaderEditor","id":152,"pos":[688,-232],"params":["Inherit","False","2","2","0","FLOAT","0","False","1","FLOAT","0","False","1","FLOAT","0"]}
{"type":"AmplifyShaderEditor.DynamicAppendNode, AmplifyShaderEditor","id":146,"pos":[736,-560],"params":["Inherit","False","FLOAT4","4","0","FLOAT","0","False","1","FLOAT","0","False","2","FLOAT","0","False","3","FLOAT","0","False","1","FLOAT4","0"]}
{"type":"AmplifyShaderEditor.SimpleMultiplyOpNode, AmplifyShaderEditor","id":151,"pos":[880,-336],"params":["Inherit","False","2","2","0","COLOR","0,0,0,0","False","1","FLOAT","0","False","1","COLOR","0"]}
{"type":"AmplifyShaderEditor.LerpOp, AmplifyShaderEditor","id":147,"pos":[1064,-536],"params":["Inherit","False","3","0","COLOR","0,0,0,0","False","1","COLOR","0,0,0,0","False","2","FLOAT","0","False","1","COLOR","0"]}
{"type":"AmplifyShaderEditor.TemplateMultiPassMasterNode, AmplifyShaderEditor","id":42,"pos":[1097.151,-111.8234],"params":["Float","False","True","-1","2","AmplifyShaderEditor.MaterialInspector","100","12","Naelstrof/SphereProjectorSubtractiveBlend","928f6a5fbd2e6444ea9bb91fa46f1aa9","True","Unlit","0","0","Unlit","2","True","True","4","1","False","","1","False","","4","1","False","","1","False","","True","3","False","","3","False","","False","False","False","False","False","False","False","False","False","True","0","False","","False","True","2","False","","False","True","True","True","True","True","0","False","","False","False","False","False","False","False","False","True","False","255","False","","255","False","","255","False","","7","False","","1","False","","1","False","","1","False","","7","False","","1","False","","1","False","","1","False","","False","True","2","False","","True","7","False","","True","False","0","False","","0","False","","True","1","False","","True","1","RenderType=Opaque=RenderType","True","2","False","0","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","False","True","1","LightMode=ForwardBase","False","False","0","True","0","False","","","0","0","Standard","1","Vertex Position","0","0","0","1","Unlit","True","False","","False","0"]}
{"wire":[152,0,144,4]}
{"wire":[152,1,150,0]}
{"wire":[146,0,144,1]}
{"wire":[146,1,144,2]}
{"wire":[146,2,144,3]}
{"wire":[151,0,144,0]}
{"wire":[151,1,152,0]}
{"wire":[147,0,151,0]}
{"wire":[147,1,144,0]}
{"wire":[147,2,150,0]}
{"wire":[42,0,151,0]}
{"wire":[42,1,150,38]}
ASEEND*/
//CHKSM=5F8D03012C2CBE563D062788B7EA3E20A7CD0DBA