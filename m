Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=51.250.124.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797923834;
	b=C2b632VTTrfPhXLKhvre/Id7YG6wIpU8hsv7IbFHFoL274Xbg+JfUb7LbkzMuDX+/wBd
	 zzyrB1IqKT/Z35hweOaqPmOaAQpzwY9aNR4gdIHbJT7oBkEbgDNZmGHz1utRZGpQsy9BH
	 lrlIr2RUQ9z4/PWijELKh426m5JZOW5n7QRuzJz0QstTFY75vGWsodZVNG7XqMOw6Q3Fu
	 k/vBE80OcPGKJCvJE9ne+Hq4WjKu0FebLoO5xv1ZBLH9VZHdD1wGqOLdX21VWazGIatr0
	 SOEACB0gA5QFrzayMWy/sJd1Ev2LfXhjj1lzYkvFNlQNAKzhB3f5CyYrALMQ3OwAASA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797923834;
	h=DMARC-Filter:Received:Received:X-Yandex-Fwd:DKIM-Signature:Received:
	 From:To:Cc:In-Reply-To:References:Subject:MIME-Version:X-Mailer:Date:
	 Message-Id:Content-Transfer-Encoding:Content-Type;
	bh=5bg1q+2gpLyIizEBfEDIulIlWwY5OIJjp586SrwfI4g=;
	b=z66N9swYDa7PVSVTT/g2+YQY7oAQ7TN6wXzdK6TSOi5SbycOyWEl5D/Mi2fbbbsakYuE
	 mBOfDQo6gGdnYUu7ghPFYptqmSInSsUaJ2hm8Q+SHI3D7FqYOfilLSVsl4bYe20HdpCNo
	 UcZNYXQ1FaKCc5sn+ObPYXmiKqgWZvBnaOEtMZfHTW6B6tt56saqGIU6bKmNi05F+XmuF
	 uiXCcmCL1pol/rQ1JbwsLK37Jm828L5YsaE/SI0g8odSvoYNJWqmfZTUI6ir1hsDH/hKk
	 f5Xyvt6B97C17Nkp2dDnlV1m1KQAxChyHGlils+9kFrTrgGgPqNiRv00IBvsO3nc+ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ya.ru;
	spf=pass smtp.mailfrom=ya.ru;
	dkim=pass header.d=ya.ru header.i=@ya.ru header.a=rsa-sha256 header.s=mail header.b=j44wbH4H;
	arc=none smtp.remote-ip=51.250.124.98
Received: from forward102a.mail.yandex.net (forward102a.mail.yandex.net [51.250.124.98])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E36C6606A334
	for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 07:17:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E36C6606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ya.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ya.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=ya.ru header.i=@ya.ru header.a=rsa-sha256 header.s=mail header.b=j44wbH4H
Received: from mail-nwsmtp-mxback-production-main-38 (mail-nwsmtp-mxback-production-main-38.yp-c.yandex.net)
	by forward102a.mail.yandex.net (postfix) with ESMTPS id 0B78BC007C;
	Tue, 22 Dec 2026 10:17:04 +0300 (MSK)
Received: from mail.yandex.ru
	by mail-nwsmtp-mxback-production-main-38 with HTTPS id wGZCoF0Mwa60-IiByH1Io;
	Tue, 22 Dec 2026 10:17:03 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ya.ru; s=mail;
	t=1797923823; bh=5bg1q+2gpLyIizEBfEDIulIlWwY5OIJjp586SrwfI4g=;
	h=Message-Id:References:Date:Cc:Subject:In-Reply-To:To:From;
	b=j44wbH4H8N77rz8lz3dpb+3vmRcQ7CwGYY2qnEqGtJi8s7cAdyvuwr3DiwRc133OX
	 drAmaAOwtOvyOT6N7tUxT7mirGSjEcODTyAysmacnYoWOJyV3ZbcyQOsiujP+4wezb
	 ajnUggDfK4VMDZLVXbQrS9rkdkghIgQVnmkMWVxU=
Authentication-Results: mail-nwsmtp-mxback-production-main-38; dkim=pass header.i=@ya.ru
Received: by mail-sendbernar-production-main-27 with HTTPS id 0daa8aaa8bcaf9c81a51724bc18d0493;
	Tue, 22 Dec 2026 10:17:02 +0300
From: Alexey Rybenko <rawpublic@ya.ru>
To: Shuah Khan <skhan@linuxfoundation.org>
Cc: valentina.manea.m@gmail.com,
	shuah@kernel.org,
	i@zenithal.me,
	linux-usb@vger.kernel.org
In-Reply-To: <7c1b74ed-7ac1-4855-ab85-4a6aec8227d6@linuxfoundation.org>
References: <88251797877705@6d76219b-f457-4b7a-9453-c83b90f0bbb1> <7c1b74ed-7ac1-4855-ab85-4a6aec8227d6@linuxfoundation.org>
Subject: Re: [PATCH RESEND] usbip: tools: Match the vhci_hcd platform driver exactly
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Mailer: Yamail
Date: Tue, 22 Dec 2026 11:17:02 +0400
Message-Id: <1441651797923822@9add743e-8a18-41f8-8874-4980407d504f>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain

Hi Shuah,

> How do you reproduce this problem? Please provide one.

I originally encountered this issue on Linux 4.19.249 with a local
USB device created by a separate virtual USB host controller driver
named usb_vhci_hcd.

To reproduce it independently of that driver, I tested the USB/IP
userspace tools from Linux v7.4 using umockdev 0.19.1 and libudev 261.
Only the userspace tools need to be built. In tools/usb/usbip, run:

    ./autogen.sh
    ./configure --with-tcp-wrappers=no
    make -j4

Create the following fixture as hcd.umockdev:

P: /devices/platform/usb_vhci_hcd.1
E: SUBSYSTEM=platform
E: DRIVER=usb_vhci_hcd
L: driver=../../../bus/platform/drivers/usb_vhci_hcd

P: /devices/platform/usb_vhci_hcd.1/usb80
E: SUBSYSTEM=usb
E: DEVTYPE=usb_device
A: bDeviceClass=09

P: /devices/platform/usb_vhci_hcd.1/usb80/80-1
E: SUBSYSTEM=usb
E: DEVTYPE=usb_device
A: idVendor=dead
A: idProduct=beef
A: bNumInterfaces=01
A: bConfigurationValue=1
A: bDeviceClass=00

P: /devices/platform/vhci_hcd.0
E: SUBSYSTEM=platform
E: DRIVER=vhci_hcd
L: driver=../../../bus/platform/drivers/vhci_hcd

P: /devices/platform/vhci_hcd.0/usb81
E: SUBSYSTEM=usb
E: DEVTYPE=usb_device
A: bDeviceClass=09

P: /devices/platform/vhci_hcd.0/usb81/81-1
E: SUBSYSTEM=usb
E: DEVTYPE=usb_device
A: idVendor=dead
A: idProduct=beef
A: bNumInterfaces=01
A: bConfigurationValue=1
A: bDeviceClass=00

Run the following as an unprivileged user, replacing the final
argument with the path to the usbip binary:

umockdev-run -d hcd.umockdev -- sh -c '
    mock="$UMOCKDEV_DIR/sys/bus/usb/drivers/usbip-host"
    mkdir -p "$mock"
    touch "$mock/bind" "$mock/match_busid"

    "$1" list -l
    "$1" bind -b 81-1
    "$1" bind -b 80-1
    cat "$mock/match_busid" "$mock/bind"
' sh /path/to/usbip

With the unmodified v7.4 tools, both devices are hidden by
list -l and both bind attempts report a bind loop.

With the patch applied, device 80-1 is listed and its bind
reaches the mocked usbip-host attributes (match_busid contains
"add 80-1" and bind contains "80-1"). Device 81-1 remains
hidden and its bind is rejected.

This reproduces the false positive and verifies that the original
protection against USB/IP bind loops still works. The fixture and
userspace tests were prepared with the coding assistance disclosed
in the patch.

The substring checks date back to January 2018. In practice, this
false positive can lead affected users to believe that standard
Linux USB/IP cannot support their devices and to resort to
proprietary alternatives. In our case, fixing the false positive
allowed us to replace a commercial USB-over-IP solution with the
standard Linux USB/IP stack.

I also verified export and import of a neutral virtual USB device
on the original Linux 4.19.249 setup with the fixed userspace tools.

Thanks,
Alexey
