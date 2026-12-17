package com.app.markeet.data;

import com.app.markeet.AppConfig;

public class Constant {
    /**
     * ------------------- DON'T EDIT THIS -------------------------------------------------------
     */

    // retry load image notification
    public static int LOAD_IMAGE_NOTIF_RETRY = 3;

    // Method get path to image
    public static String getURLimgProduct(String file_name) {
        return AppConfig.general.admin_panel_url + "uploads/product/" + file_name;
    }

    public static String getURLimgNews(String file_name) {
        return AppConfig.general.admin_panel_url + "uploads/news/" + file_name;
    }

    public static String getURLimgCategory(String file_name) {
        return AppConfig.general.admin_panel_url + "uploads/category/" + file_name;
    }

    public static String getURLPayment(String code) {
        return AppConfig.general.admin_panel_url + "services/paymentPage?code=" + code;
    }

}
