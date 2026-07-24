import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppTheme {
  //dark
  static final ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: AppColors.background,
    primaryColor: AppColors.primary,
    //text theme
    textTheme: const TextTheme(
      bodyLarge: TextStyle(color: AppColors.textMain),
      bodyMedium: TextStyle(color: AppColors.textSecondary),
    ),
    //card theme
    cardTheme: const CardThemeData(
      color: AppColors.surface,
      elevation: 4.0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(16.0)),
      ),
    ),
  );
}
/* 
  
  TEMA (APP THEME) 
  ---------------------------------------------------------
  1. brightness: Uygulamanın temel olarak aydınlık (light) mı yoksa karanlık (dark) modda mı çalışacağını belirler. Biz dark seçtik.
  2. scaffoldBackgroundColor: Uygulamadaki tüm boş sayfaların (Scaffold) varsayılan arka plan rengini AppColors'dan çeker.
  3. textTheme: Uygulama genelindeki tipografi kurallarını belirler. GoogleFonts paketini kullanarak varsayılan yazı tipini 'Inter' yapar ve büyük/küçük yazıların renklerini sabitler.
  4. cardTheme: Uygulamada oluşturulan her 'Card' (kart) widget'ının varsayılan rengini, altındaki gölge yoğunluğunu (elevation) ve köşe yuvarlaklığını (borderRadius: 16) tek bir merkezden ayarlar. Her kart çiziminde bu ayarları tekrar yazmak zorunda kalmayız.
*/