double responsiveIntroductory_screenheight(double height) {
  if (height <= 640.0) {
    return height / 2.8;
  } else if (height <= 667.0) {
    return height / 2.7;
  } else if (height <= 732.0) {
    return height / 2.2;
  } else {
    return height / 1.9;
  }
}

double logoresponsiveIntroductory_screenheight(double height) {
  if (height <= 640.0) {
    return 45;
  } else if (height <= 667.0) {
    return 50;
  } else if (height <= 800.0) {
    return 55;
  } else if (height <= 990.0) {
    return 60;
  } else {
    return 75;
  }
}

double forgetpassword_screenwidght(double width) {
  if (width <= 375.0) {
    return width / 1.5;
  } else if (width <= 428.0) {
    return width / 1.45;
  } else if (width <= 480.0) {
    return width / 1.35;
  } else {
    return width / 1.25;
  }
}

double homepage_screendiscountheight(double height) {
  if (height <= 667.0) {
    return height / 4;
  } else if (height <= 732.0) {
    return height / 4.3;
  } else if (height <= 812.0) {
    return height / 4.9;
  } else if (height <= 926.0) {
    return height / 5;
  } else if (height <= 1080.0) {
    return height / 5.6;
  } else if (height <= 1280.0) {
    return height / 6.5;
  } else {
    return height / 7;
  }
}

double homepage_screendiscoverheight(double height) {
  if (height <= 640.0) {
    return height / 3;
  } else if (height <= 667.0) {
    return height / 3.1;
  } else if (height <= 812.0) {
    return height / 3.5;
  } else if (height <= 844.0) {
    return height / 3.6;
  } else if (height <= 926.0) {
    return height / 3.7;
  } else {
    return height / 3;
  }
}

double homepage_screencheapestwidth(double width) {
  if (width <= 800.0) {
    return width / 1.1;
  } else {
    return width / 1.8;
  }
}

double ticket_screenaddsection(double height) {
  if (height <= 732.0) {
    return height / 1;
  } else if (height <= 853.0) {
    return height / 1.06;
  } else if (height <= 892.0) {
    return height / 1.15;
  } else if (height <= 960.0) {
    return height / 1.2;
  } else if (height <= 1194.0) {
    return height / 1.4;
  } else if (height <= 1366.0) {
    return height / 1.7;
  } else {
    return height / 2.2;
  }
}

double ticket_screendistanceheight(double width) {
  if (width <= 390.0) {
    return width / 6.1;
  } else if (width <= 412.0) {
    return width / 5.8;
  } else if (width <= 480.0) {
    return width / 4.8;
  } else if (width <= 834.0) {
    return width / 2.1;
  } else {
    return width / 1.9;
  }
}

double share_widgetheight(double height) {
  if (height <= 732.0) {
    return height / 3.4;
  } else if (height <= 853.0) {
    return height / 4;
  } else if (height <= 960.0) {
    return height / 4.2;
  } else if (height <= 1366.0) {
    return height / 4.5;
  } else {
    return height / 5.5;
  }
}

double Payment_screenheight(double height) {
  if (height <= 732.0) {
    return height / 3.4;
  } else if (height <= 960.0) {
    return height / 4.2;
  } else if (height <= 1366.0) {
    return height / 4.5;
  } else {
    return height / 5;
  }
}

double qrcode_screenheight(double height) {
  if (height <= 732.0) {
    return height / 4.8;
  } else if (height <= 960.0) {
    return height / 6;
  } else if (height <= 1366.0) {
    return height / 7;
  } else {
    return height / 8;
  }
}

double settings_screenheight(double height) {
  if (height <= 667.0) {
    return height / 2.6;
  } else if (height <= 732.0) {
    return height / 3;
  } else if (height <= 853.0) {
    return height / 3.2;
  } else if (height <= 892.0) {
    return height / 3.6;
  } else if (height <= 926.0) {
    return height / 3.8;
  } else if (height <= 960.0) {
    return height / 4;
  } else if (height <= 1194.0) {
    return height / 4.5;
  } else if (height <= 1366.0) {
    return height / 5.2;
  } else {
    return height / 7.5;
  }
}

double bookingresult_screenheight(double height) {
  if (height <= 732.0) {
    return height / 3;
  } else if (height <= 960.0) {
    return height / 3.5;
  } else if (height <= 1366.0) {
    return height / 4;
  } else {
    return height / 5;
  }
}

double birthday_screendate(double height) {
  if (height <= 667.0) {
    return 50;
  } else if (height <= 732.0) {
    return 100;
  } else if (height <= 853.0) {
    return 140;
  } else if (height <= 892.0) {
    return 200;
  } else if (height <= 926.0) {
    return 220;
  } else if (height <= 960.0) {
    return 250;
  } else if (height <= 1080.0) {
    return 290;
  } else if (height <= 1194.0) {
    return 380;
  } else if (height <= 1366.0) {
    return 450;
  } else {
    return 600;
  }
}

double map_screenbottompadding(double height) {
  if (height <= 667.0) {
    return 100;
  } else if (height <= 844.0) {
    return 105;
  } else if (height <= 853.0) {
    return 110;
  } else if (height <= 926.0) {
    return 115;
  } else if (height <= 960.0) {
    return 125;
  } else if (height <= 1080.0) {
    return 140;
  } else if (height <= 1194.0) {
    return 150;
  } else if (height <= 1350.0) {
    return 180;
  } else {
    return 250;
  }
}

double map_draggableheight(double height) {
  if (height <= 732) {
    return 0.16;
  } else if (height <= 926) {
    return 0.129;
  } else if (height <= 960.0) {
    return 0.12;
  } else if (height <= 1194.0) {
    return 0.1;
  } else {
    return 0.09;
  }
}

double map_driggablepadding(double height) {
  if (height <= 667.0) {
    return 90;
  } else if (height <= 732.0) {
    return 100;
  } else if (height <= 812.0) {
    return 60;
  } else if (height <= 844.0) {
    return 60;
  } else if (height <= 853.0) {
    return 95;
  } else if (height <= 926.0) {
    return 65;
  } else if (height <= 1080.0) {
    return 95;
  } else if (height <= 1194.0) {
    return 98;
  } else if (height <= 1350.0) {
    return 105;
  } else {
    return 125;
  }
}

double Payment_screenlogo(double height) {
  if (height <= 667.0) {
    return height / 3;
  } else if (height <= 732.0) {
    return height / 3.2;
  } else if (height <= 926.0) {
    return height / 3.8;
  } else if (height <= 1080.0) {
    return height / 4.6;
  } else if (height <= 1280.0) {
    return height / 5.4;
  } else if (height <= 1366.0) {
    return height / 5.8;
  } else {
    return height / 6;
  }
}

double notifi_screenheight(double height) {
  if (height <= 667.0) {
    return height / 2.5;
  } else if (height <= 853.0) {
    return height / 2.9;
  } else if (height <= 892.0) {
    return height / 3.4;
  } else if (height <= 960.0) {
    return height / 3.6;
  } else if (height <= 1080.0) {
    return height / 4.2;
  } else if (height <= 1366.0) {
    return height / 4.6;
  } else {
    return height / 5.2;
  }
}

double largetext(double height) {
  if (height <= 812.0) {
    return 16;
  } else if (height <= 926.0) {
    return 18;
  } else if (height <= 960.0) {
    return 20;
  } else if (height <= 1080.0) {
    return 22;
  } else if (height <= 1280.0) {
    return 24;
  } else if (height <= 1350.0) {
    return 26;
  } else {
    return 30;
  }
}

double middletext(double height) {
  if (height <= 812.0) {
    return 12;
  } else if (height <= 960.0) {
    return 14;
  } else if (height <= 1080.0) {
    return 16;
  } else if (height <= 1280.0) {
    return 18;
  } else if (height <= 1350.0) {
    return 22;
  } else {
    return 26;
  }
}

double smalltext(double height) {
  if (height <= 812.0) {
    return 10;
  } else if (height <= 960.0) {
    return 12;
  } else if (height <= 1080.0) {
    return 14;
  } else if (height <= 1280.0) {
    return 16;
  } else if (height <= 1350.0) {
    return 18;
  } else {
    return 22;
  }
}

double iconSize(double height) {
  if (height <= 844.0) {
    return 20;
  } else if (height <= 926.0) {
    return 23;
  } else if (height <= 960.0) {
    return 25;
  } else if (height <= 1080.0) {
    return 27;
  } else if (height <= 1280.0) {
    return 30;
  } else if (height <= 1350.0) {
    return 35;
  } else {
    return 40;
  }
}
