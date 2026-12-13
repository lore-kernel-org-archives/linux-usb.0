Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797172863;
	b=fS9GETiN51PySwdQ99tEJUVWvjRvsFm4dq/z2n9E9U71TQoFD+/Vzr7yJmE+xH44QTp4
	 2KVZsJm4xwWzRXZ+imZWwTXdD5RBlnZ8zD4sm1UWTO56wmugUV7yK4RHwZHMWDh5DGEvT
	 mc8rXMVaeDhFoHJ3NUJno4pnEmgVEdyhXMBKFAvyEN6X1t4jke9u2mKW0D+ZtI6wN1P/M
	 7BPUE51lV6DgneYdYCZQXFqYaET0SVbiTsNyqvPqR7wN1fQ3Bh6e1Pcl/LtbR2W30y+cX
	 MBop98JDcDiwGyftmzlrGZ/7SNmG7e6FqGSFqE1inBwAOBFeJ1ZexyB1O3fqbYa06UQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797172863;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type;
	bh=3AGs2jGACHuOceFcy27qDAD3U50qVLCyO5JRHPoXrSI=;
	b=bwghqh8tco2/lbjcydWlWznoHDNG/Sq+22OIB13gEPKcfL6DiPPMkuUSbaRKBqc75Wi1
	 2UM9rM9CBVYWEGs42+K1ezyKAAfhEmZB1LWdLnnw9ClibZPLVtrHnNNvPCxsqExHj/AfY
	 OibgHIeLSsvkfCkIXs/lAUDIxofvBkuGAgKPEEHQ8SjnPJt2pY0lwQ7+v/C5rppJ0hj59
	 ehKEkOTV+hBSTmyvXF1h/EUuUkLdpNxh11ujOnIM7ODmBWK4mWaoIBprgTESONYvJ/8do
	 hRV4IC3MJIi6H4s+gYPSnX1YBxDy4kRKaQy8Zio8hVGKmbKrml3q0KjohiiwoVpwJng==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yRedFb4u;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.51
Received: from mail-qv1-f51.google.com (mail-qv1-f51.google.com [209.85.219.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5317606A31D
	for <linux-usb@vger.kernel.org>; Sun, 13 Dec 2026 14:41:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5317606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yRedFb4u
Received: by mail-qv1-f51.google.com with SMTP id 6a1803df08f44-923d44585bfso2197846d6.0
        for <linux-usb@vger.kernel.org>; Sun, 13 Dec 2026 06:41:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797172862; cv=none;
        d=google.com; s=arc-20260327;
        b=ceL/4X9dVB4wBoUshIHjG9mYXffroefMq6EGcyGagXew7BiLCRvyEBfLQ1/sjR7PiA
         tNrs6t+ljxrMUxLZkF0B9xfd1X7vp2+7xc/9UTSnPeQ/Ax5NtZ7fCuWkiGBZZ725nVFY
         OAi7rH0YJqp9LE/hsPjN9V/ZIysdeNf2JY3b/d4XC3TGO+jqMXBemD000mLuabvJX0Xo
         bsekswzNcmKi2tTJlQaSLLh3xQpyAHrxM4OVsxdcJf7m12ImmjzbOeVG/tSI17LZJwfp
         Tm0MqXAe4mcNPik32HvmrUIj+Y9SszibRWAOMziFS2JsGk7LIjs2c6WXLf3MvZ5hDXBm
         J/FQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=3AGs2jGACHuOceFcy27qDAD3U50qVLCyO5JRHPoXrSI=;
        fh=VimqKRrJCN9rdcfuq5onff2+63396vNbthBTDDSyxg0=;
        b=CwbzavIX3g6HoMW+AZKW02Ho2J4M5de/LCUe0AyEqbOVvPsqa4zE8PIiN4R1JtV18m
         XmL7tosD2GjGcdlJC8HHCLdQ2LVHsLr1K8AYHLwRQsi6tD3M9DMOiNFjpzhO7dwchBMT
         u6fo5Zghgu8qAdeAUVC3dHeLNaGntPPp1ngDX/pkeD0FkrZn2M0Mkj3/22fIMjgvaRyu
         q2eKhsbYKv/bB1HHz4cjTTFVMT/7oubVSnFgcQ1N/Y6sxW4ayrBDFfng2cADZenwbPdo
         8/ErkVkKU6romqYTg6dte0OW203NQQtCdCyj07ZBsJNtl91BMjPIgtc2QA00icx5MY18
         dPXA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797172862; x=1797777662; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=3AGs2jGACHuOceFcy27qDAD3U50qVLCyO5JRHPoXrSI=;
        b=yRedFb4u7im7zfMaGlJj2OO0q/2AjH9KqcZFsnQOpBsFINPkWXRGT/jyAc6Ykpdqzh
         Y/kvI9ELaB2t7Bf8Ndo/HNH9sGxcu/RB5KIsOn/DIP9KVh9fLAFvfpX/r3njRqpvWKQT
         8WsNn9TSNlXRWgIAosZwXm9amkr/5ESG71G8NWXbQzxM+/X6JFmh5DigeXyCB+JAnQ6+
         pE8sZncL81RIEjeiUppI/eLtkZuRjl1PsmmtrFcueeOULhNaYawxdk7NbXzGjyu0DCNV
         hjvojmThnetNpcdSRh/L3EOZETFY3VBc7sQqL6DfXz0hOQ4LnvvEBc4KqZlZk+OOiCjb
         gU6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797172862; x=1797777662;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3AGs2jGACHuOceFcy27qDAD3U50qVLCyO5JRHPoXrSI=;
        b=DosXN0LsHNG9BvRJo7mf3zNVDufl4jlJFe4lc7Eq+y9hi3TSvgZV6BXZ/5gH63bNiW
         0hg5EM3ZALL2Sap+6KCNlWqgqSAwdcvu6Wj9yg4MO89eiCMXOShqxF5uGNnR31p7MJDV
         U5hhJLiBKWGgWVw1vMQUDS8OyzQz0LW6RHHuGg1iVCVd2pJCMNrwqdzCY+bsGekzk5b4
         /e9IDYfeg8yjtrphO5WHIX+t5bFFTVsuwqvYuRQnByuW9MvP7pK9j8rcACm1mAf0zRJI
         Awl6HFmSfj9Wn6o+ndXwOjQ3yIX2IlFt9z4H31BkoUHW+dN+OvacRR8/vzTX5uTVvz3j
         +tgQ==
X-Gm-Message-State: AB4q+uGls8o6Kj62jCqJB9pohqfxNQYj5TrxQcEGez9O85yoT1x/ZB97
	ltRgkEBu50e5mSEZIf2ZHo7jJqC7BaKD9j8dKq4CAymjBJ0H27XT4aWk5CyNdnq6fviSUzgIVM9
	dwIU9LWwUHYJVy5FHkFL7GP3WGS2lSHiEU5RF
X-Gm-Gg: AZFdTZdrg9r3pQezzmXKBB4ozKfYA/wM0+RFwHWfHMn7s8u71PWcyljh1JQlv6ch0ZX
	8qggFuivqYbjGszZJ+0zCrqoBSB9mkoz8U3FiY2UOJYbO3KawA7Wh/eRJl4K/361sMgtZR8Wr84
	l4a1RzSWF4kD1tEASKCWbAN21o5F0RqTfRp9JJ2pAqEzYc1wKt9s5v3kG58uRcXDKm0aZfSPzbl
	E6eRCWgUaKkbmNA5m5+RCNdI+CvAcYVv5ZFseMY2YXIUGfzYXb0hlhfOT0ES05xhqAyeF2C6jRX
	s2TOFKlWFYWtjzAM2dXmBX5DqAIMWobFQFKhlk3e09DMLxaw99xc4YewYDASGGCjeE8Pm0y+Km7
	TdMRJ25kYfPM1PVTkFIs67UvpKtY2TAk2eaPjHpL/nIsqAuEfXr5T2yXQ3l0ZN3U3Sqzsg8aFZo
	+nvknwjA4TauyXI2746A==
X-Received: by 2002:a05:6214:ca1:b0:91e:f3c9:1b5b with SMTP id
 6a1803df08f44-923f3dabfb4mr136508726d6.3.1797172861577; Sun, 13 Dec 2026
 06:41:01 -0800 (PST)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: T Saha <tsaha231003@gmail.com>
Date: Sun, 13 Dec 2026 20:10:50 +0530
X-Gm-Features: Aa3M54qQnt0Sn0CvKce53koKsupLOHpARkbOeCW8nC2mAaVQTKj6sjTy4iizUNs
Message-ID: <CANywZH2Rixcpj_42MNGjo_QvwOZRXfoT=g2xKQSJ7TsVDzYwqQ@mail.gmail.com>
Subject: [BUG/QUIRK] USB: add USB_QUIRK_DISCONNECT_SUSPEND for YSPRINGTECH
 Optical Mouse (10c4:0005)
To: linux-usb@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

I would like to report a suspend regression and request adding
USB_QUIRK_DISCONNECT_SUSPEND for the following USB optical mouse:

  Vendor/Product: 10c4:0005 (Silicon Labs / YSPRINGTECH)
  Manufacturer:   YSPRINGTECH
  Product:        USB OPTICAL MOUSE
  bcdDevice:      0.00

Environment:
  - Working kernel: Ubuntu 24.04 (Linux 6.8)
  - Failing kernel: Ubuntu 26.04 (Linux 7.0.0-48-generic)
  - Host controller: AMD 400-series PTXH (0000:02:00.0, PCI ID 1022:43d5)

Symptom:
When this mouse is connected to the AMD PTXH xHCI controller (with PTXH
ACPI wakeup enabled for keyboard wake), S3 suspend (and s2idle fallback)
consistently aborts with error -16 (EBUSY):

  xhci_hcd 0000:02:00.0: PM: pci_pm_suspend(): hcd_pci_suspend returns -16
  xhci_hcd 0000:02:00.0: PM: dpm_run_callback(): pci_pm_suspend returns -16
  xhci_hcd 0000:02:00.0: PM: failed to suspend async: error -16
  PM: Some devices failed to suspend, or early wake event detected
  usb 3-6: reset low-speed USB device number 5 using xhci_hcd

Disabling power/wakeup on the mouse, unbinding the driver, and setting
authorized=0 before suspend do not resolve the issue. Physically
unplugging the mouse allows S3 suspend and keyboard wake to succeed
cleanly.

Verified Fix:
Applying the kernel parameter:

  usbcore.quirks=10c4:0005:m

(USB_QUIRK_DISCONNECT_SUSPEND) completely resolves the issue. With this
quirk active, the system enters S3 deep sleep cleanly, wakes via keyboard
on the same PTXH controller, and re-enumerates the mouse properly on
resume.

Could 10c4:0005 be added to drivers/usb/core/quirks.c with
USB_QUIRK_DISCONNECT_SUSPEND?

Verbose lsusb output (`lsusb -v -d 10c4:0005`):

Bus 003 Device 003: ID 10c4:0005 Silicon Labs USB OPTICAL MOUSE
Negotiated speed: Low Speed (1Mbps)
Device Descriptor:
  bLength                18
  bDescriptorType         1
  bcdUSB               2.00
  bDeviceClass            0 [unknown]
  bDeviceSubClass         0 [unknown]
  bDeviceProtocol         0
  bMaxPacketSize0         8
  idVendor           0x10c4 Silicon Labs
  idProduct          0x0005 USB OPTICAL MOUSE
  bcdDevice            0.00
  iManufacturer           1 YSPRINGTECH
  iProduct                2 USB OPTICAL MOUSE
  iSerial                 0
  bNumConfigurations      1
  Configuration Descriptor:
    bLength                 9
    bDescriptorType         2
    wTotalLength       0x0022
    bNumInterfaces          1
    bConfigurationValue     1
    iConfiguration          0
    bmAttributes         0xa0
      (Bus Powered)
      Remote Wakeup
    MaxPower              100mA
    Interface Descriptor:
      bLength                 9
      bDescriptorType         4
      bInterfaceNumber        0
      bAlternateSetting       0
      bNumEndpoints           1
      bInterfaceClass         3 Human Interface Device
      bInterfaceSubClass      1 Boot Interface Subclass
      bInterfaceProtocol      2 Mouse
      iInterface              0
        HID Device Descriptor:
          bLength                 9
          bDescriptorType        33
          bcdHID               1.11
          bCountryCode            0 Not supported
          bNumDescriptors         1
          bDescriptorType        34 Report
          wDescriptorLength      64
          Report Descriptors:
            ** UNAVAILABLE **
      Endpoint Descriptor:
        bLength                 7
        bDescriptorType         5
        bEndpointAddress     0x81  EP 1 IN
        bmAttributes            3
          Transfer Type            Interrupt
          Synch Type               None
          Usage Type               Data
        wMaxPacketSize     0x0008  1x 8 bytes
        bInterval              10
Device Status:     0x0000
  (Bus Powered)

Thanks,
T Saha
