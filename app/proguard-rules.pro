# 1. Conservar anotaciones (@Serializable, @SerialName, @GET, @POST)
-keepattributes *Annotation*, Signature, InnerClasses, EnclosingMethod

# 2. Proteger Retrofit y sus interfaces
-dontwarn retrofit2.**
-keep class retrofit2.** { *; }
-keep class com.example.cbtano5.InterfaceApi.** { *; }

# 3. Proteger los Modelos de Datos (JSON con Kotlinx Serialization)
-keep class com.example.cbtano5.Modelo.** { *; }
-keep class com.example.cbtano5.Modelo.**$* { *; }

# 4. Evitar advertencias de red (OkHttp) e imágenes (Glide)
-dontwarn okhttp3.**
-dontwarn okio.**
-keep public class * implements com.bumptech.glide.module.GlideModule