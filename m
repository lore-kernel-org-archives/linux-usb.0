Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797700656;
	b=mFRfUyGSKNUiLo2+R5lBuwTcM+jpUdzjI5G3n1xCYyW1bMaNc+BfJTFUxO+cxnQ85y1+
	 qCok0aUe5gflYsD7cXN2HIMjnpWEcShH6EcDavyyPDgdzVslh1DpR2/UirGCzp8qa1Ndc
	 0sLn/ymv2fcXWCIC41hMieq5MaaPpKQ/T0u/usVm4qaJYoejZ6Aovk9He+W5MW4Ek489/
	 xByu7eygBnQjlyayvm3CqY2YXiECxTrqGQRZuj2mxPVrrDmgsImQhYtBiJ2l+acP238Rd
	 h8nkFJLjeqXtbV0x3Vy6l4BcQ7Y0V20vDISXPv77STZXzLhW68VcMcRNkvrP7A8HcuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797700656;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kQLXEDbthDU+vm6VqOvpWzuHt72NdvvoHHMpW5MV0q4=;
	b=ir8D7Duk7S7+QPzuzQEjaGvl3LFnxdkjhADry2xs6JVd5nEZwLoNheUf2/qJpLdgnWal
	 8oTvfNzJJTFJZz12Tv7T7LPycnV6QJ2STndtTWflpSeh6y75MwZwcjOoYKyiBhVXMn3e6
	 q29WqxbQtLFfQgl7A6pNrWN97+pDDhzdRpD6Q/aIYdM3jgRJvpAyKuoxlIhVQyx+35Orc
	 qcsYj4MH8GYGjOhCqw9auXPtQjFTkeKRQFIpi3edmKvM6g1tu3cU75NddzncVMy8paF5r
	 fqmruWSTruMX4VNPAPQrXm4ff1TS7gIpi5Z9aCrgOqL/rCH2ScE7ASL8DHcN1q/FIUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f7wK14Gq;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 532F2606A332
	for <linux-usb@vger.kernel.org>; Sat, 19 Dec 2026 17:17:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 532F2606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f7wK14Gq
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1b5d5f9938cso2757485c88.1
        for <linux-usb@vger.kernel.org>; Sat, 19 Dec 2026 09:17:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797700654; x=1798305454; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kQLXEDbthDU+vm6VqOvpWzuHt72NdvvoHHMpW5MV0q4=;
        b=f7wK14GqLb40gj4+kbFNQgbUcpZhkD9LtcklyDEchfU6MhpYqeIfyUNUqZYO/bivvc
         ACW8J2atWIqm/8JT3Q7Z4+W64AAce8mfuoA84DIeBmBbibtJq9Hc20An41lfirg3yAF3
         TGhpPS3drG4sOoFSc4lpzZt/JZQJ9Obzma0pVCjn2fufg/KcHPI0VxB7Ut9PYJuIH2je
         jRWYeOoofYKVybUXzBLE8Dwtd2cJES4j0GFm2Zhl2gfx3bKj66G/FYbhlKxa6XcIRHTR
         HXXhCjlwDdKQQEW0P6sUlFsf8oUr7qSpGJwdVQuD85h7XZO20rZ/85z38qbdIWYtpLkg
         a5Qw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797700654; x=1798305454;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kQLXEDbthDU+vm6VqOvpWzuHt72NdvvoHHMpW5MV0q4=;
        b=OFjBtwnzqZg6tDyYUsuasNp/2HkSmEsWJlFj8as1uwQD15VKxfRjDYhTQvy8zbmhsY
         FKwybvj6hJQ13ccJvqh8S/PGLf6viS7JHfT9owknIr60evr751+J2oSIgEc/+X4/Tyxn
         0Z9F6je5vlAEjkpGcQd6om/Nl+q6BEOrr08vk3Fzkwkqezfhc3bCQNRVsyMBx/DZLNPo
         XW7q2Jm9z0i2ToA0FVQmpBds+53AJEM2UYrO+z2teW1R6kKhOMBlWGmeMz9UfwvawlUU
         b0Asw6OaShDTo8GLPt1cJY0GkqyUEOSXCqt7AsOcjVJ3I3VU4wTJDHmcgh8U3k+tZn3/
         ssgQ==
X-Forwarded-Encrypted: i=1; AL+hErFKhSvjd/aQTacd7DP08Fkm3K4UP6wWK0wrKm3bcu9T/4dE5Oc99203NvTERtQZcqhqCwMSR7pc3c0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEmbNxHp0ALDCxnmtauKg8C3NiRS9te3bLE2C7Kvg36Y5SluxzY
	Gtmwv8hMKHDQSqJHsvqoRtTpdCFCa04TE3zXy9OAuPHX1WnXqgVxeMDj
X-Gm-Gg: AZFdTZd1TY0lrrIb7bLz88bwpTexSzif7AB4e+EgeiD4Wvf6u/1+q3Cj4NxbnYs3MaF
	XpCsM/R2jB6U253eFBFalwk4j3a4RwmDgaA/fTgOLUIA+0i9f5BcR9H1NmYv4DaSqULTnN9lAfM
	M9HyE4WdTdqi4snniB66CWKIK7HJWMJOSELsZo5TGb5hjFJsAmQeY0z6tNwr75vGET/HvAq/6ts
	hOk5Id8jrDRChxRDDaVmOdFgFEQ0pUdiW4gv9vOmPYsvUYjHEQW7T4ZU29j/7vVSaa7UXo290D2
	cGYIdqeYXAKddqV10URRebmiz3hndqwjf6kxEnP5aFlQ5lz5A+vI0S8IdxsbtmVVwZi5x6z8eRJ
	Oi3ZfPpB/NJJRinpLTzH6LMRzSV/Yy7h2snIDj2hr1heUSCw1oCnhSzKwyCAmJRb9Z3xlkdSgfG
	JlNsXGaz3nwbcrwYzISFf23Y3M1V7f8p33nJyjZLTPntydMWgz88t7UCGRq2rA4SGk9GoFy/5NF
	7EuNQH4094r0jDib2ptwmy7hRiDY9BPXUTaVRkbtuNp7BQtehAh8ARdFwFeDOjfMsYdC+lAmgdN
	mMRPOaS5GgtnGXL8iEYIwtyDj7hOlkUg+zkoSm2uD9vL0GGsDwMVwRSoD21+jQ==
X-Received: by 2002:a05:701b:4650:10b0:190:da74:2c89 with SMTP id a92af1059eb24-1c1506b7f0bmr2215897c88.21.1797700654218;
        Sat, 19 Dec 2026 09:17:34 -0800 (PST)
Received: from vineet-kernel.. ([106.51.245.14])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm7471928c88.12.2026.12.19.09.17.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 09:17:33 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: gregkh@linuxfoundation.org
Cc: rafael@kernel.org,
	dakr@kernel.org,
	johan@kernel.org,
	driver-core@lists.linux.dev,
	linux-usb@vger.kernel.org,
	Vineet Thakran <vineet789thakran@gmail.com>,
	syzbot+cea0030a649d7f1f8039@syzkaller.appspotmail.com,
	stable@vger.kernel.org
Subject: [PATCH] driver core: bind an already claimed device even if drivers_autoprobe is 0
Date: Sat, 19 Dec 2026 17:17:11 +0000
Message-ID: <20261219171711.234455-1-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

usb_driver_claim_interface() can be called on an interface that has not
been registered yet. cdc_ncm does this for the data interface from the
probe of the control interface. In that case it only sets dev->driver
and leaves the bind to the later device_add() of that interface.

device_add() ends in device_initial_probe(), which does nothing at all
when drivers_autoprobe of the bus is 0. device_bind_driver() is then
never called for the claimed interface, which is left half bound: it has
dev->driver set, but it is not on the klist of the driver, and it has
none of the sysfs links of a bound device.

When the device is disconnected, cdc_ncm_unbind() releases the data
interface with usb_driver_release_interface(), which calls
device_release_driver(). That calls klist_remove() for a knode_driver
that was never added, and klist_put() dereferences the NULL n_klist.

Writing drivers_autoprobe needs root, and the window is only the time
between the probe of the control interface and the device_add() of the
data interface, but syzbot found it with a reproducer.

A device that already has a driver was not matched by autoprobing, its
driver was chosen explicitly. Run __device_attach() for it whatever
drivers_autoprobe says. With dev->driver set, __device_attach() only
calls device_bind_driver() and does not probe any other driver, so
devices without a driver still honour drivers_autoprobe.

Fixes: b8c5cec23d5c ("Driver core: udev triggered device-<>driver binding")
Reported-by: syzbot+cea0030a649d7f1f8039@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=cea0030a649d7f1f8039
Cc: stable@vger.kernel.org
Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
---

Notes:
    Reproduced and tested in QEMU (arm64, KASAN, lockdep), next-20261211
    base, dummy_hcd + raw-gadget. The device is a raw-gadget emulation of the
    CDC MBIM device from the syzbot reproducer (same descriptors, bound by
    cdc_mbim, which uses cdc_ncm_bind_common()/cdc_ncm_unbind()). The emulator
    holds its reply to GET_NTB_PARAMETERS for 4 s, i.e. while the host is inside
    cdc_ncm_bind_common() with the data interface claimed but not registered, and
    the test writes 0 to /sys/bus/usb/drivers_autoprobe in that window. The syzbot
    reproducer wins the same race with 4 looping processes; this only makes the
    window deterministic, no kernel code is modified. After the bind, the device
    is disconnected.
    
    1. The bug exists (unpatched kernel):
       - 3 runs out of 3: "KASAN: null-ptr-deref in range [0x58-0x5f]" in
         klist_put(), same call chain as syzbot:
           klist_put <- klist_remove <- device_release_driver_internal <-
           device_release_driver <- usb_driver_release_interface <-
           cdc_ncm_unbind <- cdc_mbim_unbind <- usbnet_disconnect <-
           usb_unbind_interface <- ... <- hub_event
       - state after the bind, before the disconnect:
           1-1:1.0 driver -> cdc_mbim
           1-1:1.1 driver link: NONE   (dev->driver is set, see the oops)
           /sys/bus/usb/drivers/cdc_mbim lists only 1-1:1.0
       - control run, same test but drivers_autoprobe left at 1: no oops, 1-1:1.1
         linked to cdc_mbim, the driver lists 1-1:1.0 and 1-1:1.1.
    
    2. Root cause (confirmed by the state above and the code):
       usb_driver_claim_interface() sets dev->driver of the not yet registered
       data interface and defers the bind to device_add(); device_add() ->
       bus_probe_device() -> device_initial_probe() skips __device_attach() when
       drivers_autoprobe is 0, so device_bind_driver() (klist_add_tail() and the
       sysfs links) never runs, and the unbind later removes a node that was never
       added. The conditional skip was added by b8c5cec23d5c in bus_attach_device().
    
    3. The bug is fixed (patched kernel):
       - 3 runs out of 3: no oops, no KASAN/lockdep/WARNING; 1-1:1.1 is linked to
         cdc_mbim and listed by the driver, even though drivers_autoprobe is 0 when
         its device_add() runs; the disconnect unbinds cleanly.
       - control run (autoprobe left at 1): unchanged and clean.
       - with drivers_autoprobe set to 0 before the device is connected nothing is
         bound and nothing crashes, as before. In that case the generic USB driver
         does not even select a configuration, so this does not exercise the
         interface path, it only shows the plain autoprobe=0 behaviour is the same.
    
    Not covered: other buses (only usb_driver_claim_interface() is known to set
    dev->driver before device_add()), real USB hardware (everything ran on the
    emulated dummy_hcd controller with a software-emulated device).

 drivers/base/dd.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/base/dd.c b/drivers/base/dd.c
index 06ebe7ee8b8f3..561e34effd626 100644
--- a/drivers/base/dd.c
+++ b/drivers/base/dd.c
@@ -1187,7 +1187,7 @@ void device_initial_probe(struct device *dev)
 	if (!sp)
 		return;
 
-	if (sp->drivers_autoprobe) {
+	if (sp->drivers_autoprobe || dev->driver) {
 		ret = __device_attach(dev, true);
 		if (ret == 2)
 			__device_attach(dev, false);
-- 
2.43.0

