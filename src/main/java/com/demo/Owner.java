package com.demo;

//public @interface Owner {
//
//}


public class Owner {
    private int ownerId;
    private String name;
    private String mobile;
    private String vehicleNumber;

    public Owner(int ownerId, String name, String mobile, String vehicleNumber) {
        this.ownerId = ownerId;
        this.name = name;
        this.mobile = mobile;
        this.vehicleNumber = vehicleNumber;
    }

    public int getOwnerId() { return ownerId; }
    public String getName() { return name; }
    public String getMobile() { return mobile; }
    public String getVehicleNumber() { return vehicleNumber; }
}
