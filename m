Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796958532;
	b=kGTpzy9oA2LLVd6ygakSUz0LcKsfZTpkZxB4pHHlhZX6x0I6vM66DRRb41ojeIKHr5gZ
	 QNpSDySRVB9a7+rl0lX07ScppwsFxY9p73+McCIA4SnFht3altA1cPJxvHeolnYJJCRRP
	 /cf2ENhTXvZJotUTo/EOLT0iRGe1F8AGLNZ9wvCkKC85LuaIMEIN7dkAlNa2S3fpiW69L
	 Q49MwXlt1JIFjF3RmeYaYt3Mc33NEPd2ntWkHqa7pdru4kcjx06Tbv6VzT/R61hCTRbXD
	 9lvhyDl4OJqk8GB20HknqLi/ACR5ZAzFRs43qbmK1NhJj+WiHOmVTXcc3cc+mG9NSRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796958532;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vhtgp/mAtEepXORT1CRzJ0rtdOjcL27xCtQ8dm6h2+w=;
	b=skQZ8N3TVsUPmWFcWhH/gnlWu9/M8/YRLYAhg3O5hi9fuW+j94nBpJmBIGzMTYEhPjyi
	 wNNGFt4ZN8xBvo3aqskRsL0+NR/1Y96Rw760TFqNWAaJpdTuNOojMlDV4HjoboJM1xB+V
	 Qoz9Llv0mrAkC9IxnKVFQgVfcIBNIh9RU+1yc3W7iYniHEcjKYjKfwUypyeJFKOnh+TzA
	 3/VhFJ58XxxnUF0mbDGePv2R+5Gl1WwDujyZHnpR9gVkZ72v+eWx/BiO6H3hwKTsxR7Qd
	 XxvfPGN9vomTNcSIUb7jLj8tyxY8vMJy/t3KGM05mfPSYXYSOBNDiD0r/ETlTumkgJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xw1S5VN8;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47EB8606A6B3
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 03:08:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47EB8606A6B3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xw1S5VN8
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-387486ad5abso815873eec.0
        for <linux-usb@vger.kernel.org>; Thu, 10 Dec 2026 19:08:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796958531; x=1797563331; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vhtgp/mAtEepXORT1CRzJ0rtdOjcL27xCtQ8dm6h2+w=;
        b=xw1S5VN8imDNYTLkLi6hpPM/JCTAMizUZlWMw3Vb8vyFNRIJi/RJkBwxO47xzN+ywU
         sPoi5MEB7EiXpz5b98Dxgj6a+mjJRfDiAqXEILHCzqAw8GCqR91uEWaoP8x85s/0axg/
         WvBLbWNm9l6KO4CK9tjia1b7C+6Hyfc8edS6MyRJnmzBRWzfiQCn7gfNqLePXyoVXFJk
         O8AwJp87Ogt3J9Ol1+ccatVPTWSpl7/4t1u2hgVV4NlVzgvKSgIpJ+cq69ztFVRgz4fH
         bNhObsoVEgkAQjguKyN1ER9HWdwmqAI6AnKMkkQwBc8JQXzXgCdamXYP0CyF5FME/V/N
         LyoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796958531; x=1797563331;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vhtgp/mAtEepXORT1CRzJ0rtdOjcL27xCtQ8dm6h2+w=;
        b=04kQZ6cKGQ9+mMpbNoZlUu+ThU1+H3orY0hIO7RMEDbW6SfU57n3+aL8J1UMxskb38
         ii+HWxpBCDPLnuVd4bGm2HZD/nu93+lL/7sefHxkVv6P143DQcTUU3tgjKRL6Hks4+7B
         sI4QdXn3gwQM3vLD9J2NMcLPbmmTWg+Q7uPQciLMc8jtTUfEfmhD3h1ku0GSdQF00g4n
         P/JFzpIxKniYBK1wDkAj8u87cjWDT9ymVJwrd1q3AsHwIO5/tGyugQlR4rdRUs9T90R1
         UtVvSQk3hh2OABfxcKjTXn/MonzbdZJkM7KdxNRKZGlQfxNhg9XRPIkWfZRQFzuFdV5Q
         oEag==
X-Forwarded-Encrypted: i=1; AL+hErFPGY+krH336C8EkCg6MAw+RaXjEnIp+mWp2+rrMY1agdvSu9V6trFPg5ie0GywYKfcOazjfw/oIsc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFisZVDLAn0E+6yNs67yqleih4tCamkM4mIQIgblTkKeSu70Yah
	FTl1LpQ7aPnRWrG8dUnqWvkX524bH4Z3WKA9+Qr3W+HU0THehG6HdJwo
X-Gm-Gg: AZFdTZewK4EOHM4cA9LMS295Qan3DK4QWX5g4XlMKHYzUxg0O6tf+46/CW8bu3MeVeX
	nkCvvC6UiCwJ8JehNd2Cnp83c8mGzZ+yAqMUQ1YyaFURFeQKl6EQC5vNdgo8nqx6jat8UR6/jMn
	hQBgfe8i/bdHdt4WrdMsKrQwBuh/qnkp9qHS0Z6tK6FGfG1tCYHIRXfDvAJ1kdvfnqI8xb6MQ8n
	W9OPlj0s9Z7edqHJgvMbtJiVqmRm6l4jhx4sR+s13FEFxa68iBNlZLI2W+6jD/jrl0P0ooUOjDO
	g8nHBBkC2ApYbZZ5Skxmxt/fQN5q1/FFLMNbuDhkRwpqzejaSh+ynT9KSaR1BHiVGiwqmE/9paT
	tZaV1NJ+CnWNWcLMQL8R20NF1DXjBt5s8+UC5afWcgs+dZDve6JcyqiWEKhdfG9T3WAQ8GzjlP4
	bTKcy8IOnIO0cqaz+9ieZkjMf1H/us69+C+MEW3K0dwusYFb0criffOjcnthnzUa7bnNUqVGZJO
	ZY8tpvGek/pGU7yaZEUlHR8Qmhuh169SsWUBNZijJ8BNnoa5H2SWo9X4wDehmMUen1UTYfyTvBN
	oON5QzmjmBVXDUEnfQ8bZNmhrmJhTW+Lbd0RHveRLATocz6v8dK2PGrZPtvMjdGZM/Do9RuMFwn
	0jnLnT+onHff7yw0TgQT52KT9iBM6gQ==
X-Received: by 2002:a05:7301:578c:b0:386:aff0:6109 with SMTP id 5a478bee46e88-389e34e1ed4mr1158349eec.2.1796958531367;
        Thu, 10 Dec 2026 19:08:51 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e7797929sm920007eec.19.2026.12.10.19.08.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 19:08:51 -0800 (PST)
From: "Derek J. Clark" <derekjohn.clark@gmail.com>
To: jikos@kernel.org,
	bentiss@kernel.org
Cc: linux-input@vger.kernel.org,
	kernel@lists.opengamingcollective.org,
	gregkh@linuxfoundation.org,
	linux-usb@vger.kernel.org,
	pgriffais@valvesoftware.com,
	derekjohn.clark@gmail.com
Subject: [PATCH v3 9/9] Docs/ABI: Add sysfs entries for hid-msi
Date: Thu, 10 Dec 2026 19:08:44 -0800
Message-ID: <20261211030844.1379480-10-derekjohn.clark@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211030844.1379480-1-derekjohn.clark@gmail.com>
References: <20261211030844.1379480-1-derekjohn.clark@gmail.com>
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

hid-msi has exposed sysfs attributes since 7.3 and none of them are
documented. Add the twelve attributes on the HID device and the six on the
RGB LED device, including the commit attribute this series adds. The
entries record which files depend on firmware support, which ones reach
the MCU on a read, and the errors the driver returns.

Add a Documentation F: line to the MSI HID DRIVER entry so changes to the
file reach linux-input.

Signed-off-by: Derek J. Clark <derekjohn.clark@gmail.com>
---
 .../ABI/testing/sysfs-driver-hid-msi          | 270 ++++++++++++++++++
 MAINTAINERS                                   |   1 +
 2 files changed, 271 insertions(+)
 create mode 100644 Documentation/ABI/testing/sysfs-driver-hid-msi

diff --git a/Documentation/ABI/testing/sysfs-driver-hid-msi b/Documentation/ABI/testing/sysfs-driver-hid-msi
new file mode 100644
index 000000000000..4a6f67aaf850
--- /dev/null
+++ b/Documentation/ABI/testing/sysfs-driver-hid-msi
@@ -0,0 +1,270 @@
+What:		/sys/bus/usb/devices/<busnum>-<devnum>:<config num>.<interface num>/<hid-bus>:<vendor-id>:<product-id>.<num>/gamepad_mode
+Date:		December 2026
+KernelVersion:	7.3
+Contact:	linux-input@vger.kernel.org
+Description:	This controls the operating mode of the gamepad interface.
+
+		Values are xinput, dinput or desktop. Read returns -EINVAL when
+		the MCU reports a value the driver has no name for.
+
+		A write also carries the current value of mkeys_function, because
+		the MCU takes both fields in one report.
+
+		Reads query the MCU. Reads and writes return -ENODEV before
+		the device state is read and -EBUSY while the device is
+		suspended. Writes return -EAGAIN while the driver re-reads
+		the MCU state after a reset.
+
+		Applies to MSI Claw line of handheld devices.
+
+What:		/sys/bus/usb/devices/<busnum>-<devnum>:<config num>.<interface num>/<hid-bus>:<vendor-id>:<product-id>.<num>/gamepad_mode_index
+Date:		December 2026
+KernelVersion:	7.3
+Contact:	linux-input@vger.kernel.org
+Description:	This displays the available options for the gamepad_mode attribute.
+
+		Values are xinput, dinput or desktop.
+
+		Applies to MSI Claw line of handheld devices.
+
+What:		/sys/bus/usb/devices/<busnum>-<devnum>:<config num>.<interface num>/<hid-bus>:<vendor-id>:<product-id>.<num>/mkeys_function
+Date:		December 2026
+KernelVersion:	7.3
+Contact:	linux-input@vger.kernel.org
+Description:	This controls what the M buttons do.
+
+		Values are macro, disabled or combination. Read returns
+		-EINVAL when the MCU reports a value the driver has no name
+		for.
+
+		A write also carries the current value of gamepad_mode, because
+		the MCU takes both fields in one report.
+
+		Reads query the MCU. Reads and writes return -ENODEV before
+		the device state is read and -EBUSY while the device is
+		suspended. Writes return -EAGAIN while the driver re-reads
+		the MCU state after a reset.
+
+		Applies to MSI Claw line of handheld devices.
+
+What:		/sys/bus/usb/devices/<busnum>-<devnum>:<config num>.<interface num>/<hid-bus>:<vendor-id>:<product-id>.<num>/mkeys_function_index
+Date:		December 2026
+KernelVersion:	7.3
+Contact:	linux-input@vger.kernel.org
+Description:	This displays the available options for the mkeys_function attribute.
+
+		Values are macro, disabled or combination.
+
+		Applies to MSI Claw line of handheld devices.
+
+What:		/sys/bus/usb/devices/<busnum>-<devnum>:<config num>.<interface num>/<hid-bus>:<vendor-id>:<product-id>.<num>/button_mapping_options
+Date:		December 2026
+KernelVersion:	7.3
+Contact:	linux-input@vger.kernel.org
+Description:	This displays the available options for the button_m1 and
+		button_m2 attributes.
+
+		Values are gamepad event names, keyboard key names, media key
+		names, mouse button and wheel event names, and DISABLED,
+		separated by spaces.
+
+		This attribute is only present on firmware that supports M button
+		mapping.
+
+		Applies to MSI Claw line of handheld devices.
+
+What:		/sys/bus/usb/devices/<busnum>-<devnum>:<config num>.<interface num>/<hid-bus>:<vendor-id>:<product-id>.<num>/button_m1
+Date:		December 2026
+KernelVersion:	7.3
+Contact:	linux-input@vger.kernel.org
+Description:	This controls the keys and events sent when the M1
+		button is pressed.
+
+		Writing takes up to five names from button_mapping_options,
+		separated by spaces. Slots the write does not fill are cleared, and
+		writing no names clears the mapping.
+
+		Reads query the MCU. Read returns the names that are set,
+		separated by spaces. A cleared slot is not named, and a
+		fully cleared mapping reads back "(not set)".
+
+		This attribute is only present on firmware that supports M button
+		mapping. Returns -ENODEV before the device state is read and -EBUSY
+		while the device is suspended.
+
+		Applies to MSI Claw line of handheld devices.
+
+What:		/sys/bus/usb/devices/<busnum>-<devnum>:<config num>.<interface num>/<hid-bus>:<vendor-id>:<product-id>.<num>/button_m2
+Date:		December 2026
+KernelVersion:	7.3
+Contact:	linux-input@vger.kernel.org
+Description:	This controls the keys and events sent when the M2
+		button is pressed.
+
+		See button_m1 for the accepted format and the errors returned.
+
+		This attribute is only present on firmware that supports M button
+		mapping.
+
+		Applies to MSI Claw line of handheld devices.
+
+What:		/sys/bus/usb/devices/<busnum>-<devnum>:<config num>.<interface num>/<hid-bus>:<vendor-id>:<product-id>.<num>/rumble_intensity_left
+Date:		December 2026
+KernelVersion:	7.3
+Contact:	linux-input@vger.kernel.org
+Description:	This controls setting the intensity of the left rumble motor.
+
+		Values are 0-100.
+
+		This attribute is only present on firmware that supports rumble.
+		Returns -ENODEV before the device state is read and -EBUSY while
+		the device is suspended.
+
+		Applies to MSI Claw line of handheld devices.
+
+What:		/sys/bus/usb/devices/<busnum>-<devnum>:<config num>.<interface num>/<hid-bus>:<vendor-id>:<product-id>.<num>/rumble_intensity_right
+Date:		December 2026
+KernelVersion:	7.3
+Contact:	linux-input@vger.kernel.org
+Description:	This controls setting the intensity of the right rumble motor.
+
+		Values are 0-100.
+
+		This attribute is only present on firmware that supports rumble.
+		Returns -ENODEV before the device state is read and -EBUSY while
+		the device is suspended.
+
+		Applies to MSI Claw line of handheld devices.
+
+What:		/sys/bus/usb/devices/<busnum>-<devnum>:<config num>.<interface num>/<hid-bus>:<vendor-id>:<product-id>.<num>/rumble_intensity_range
+Date:		December 2026
+KernelVersion:	7.3
+Contact:	linux-input@vger.kernel.org
+Description:	This displays the available options for the rumble_intensity_left
+		and rumble_intensity_right attributes.
+
+		Values are 0-100.
+
+		This attribute is only present on firmware that supports rumble.
+
+		Applies to MSI Claw line of handheld devices.
+
+What:		/sys/bus/usb/devices/<busnum>-<devnum>:<config num>.<interface num>/<hid-bus>:<vendor-id>:<product-id>.<num>/reset
+Date:		December 2026
+KernelVersion:	7.3
+Contact:	linux-input@vger.kernel.org
+Description:	Resets the internal MCU to factory defaults.
+
+		Writing a true value initiates, a false value returns -EINVAL.
+		Returns -ENODEV before the gamepad interface is registered and
+		-EBUSY while the device is suspended. Settings that have not
+		been committed to flash are lost.
+
+		Applies to MSI Claw line of handheld devices.
+
+What:		/sys/bus/usb/devices/<busnum>-<devnum>:<config num>.<interface num>/<hid-bus>:<vendor-id>:<product-id>.<num>/commit
+Date:		December 2026
+KernelVersion:	7.5
+Contact:	linux-input@vger.kernel.org
+Description:	Copies the working copy of the MCU settings into flash.
+
+		Writing a true value initiates, a false value returns -EINVAL.
+		Returns -ENODEV before the gamepad interface is registered.
+
+		The settings covered are the M button mappings, the rumble
+		intensities, and the RGB effect, color, brightness and speed.
+		Writes to those attributes reach the working copy at once, and
+		only this attribute makes them survive an MCU power loss.
+
+		Every write is a flash write against a limited device lifetime.
+		Write it once when a configuration should survive, and not after
+		every change.
+
+		Returns -EAGAIN while an RGB update has not reached the MCU, and
+		-EBUSY while the device is suspended.
+
+		Applies to MSI Claw line of handheld devices.
+
+What:		/sys/class/leds/msi_claw:rgb:joystick_rings/effect
+Date:		December 2026
+KernelVersion:	7.3
+Contact:	linux-input@vger.kernel.org
+Description:	This controls the display effect of the RGB interface.
+
+		Values are monocolor, breathe, chroma, rainbow or frostfire.
+
+		monocolor and breathe display the color written to
+		multi_intensity. chroma, rainbow and frostfire use a fixed color
+		sequence held by the driver, and the value written to brightness
+		applies to every effect.
+
+		Returns -ENODEV while the RGB interface is not registered and
+		-EAGAIN while the driver re-reads MCU state after a reset.
+		Reads return the value held by the driver and do not query
+		the MCU.
+
+		Applies to MSI Claw line of handheld devices.
+
+What:		/sys/class/leds/msi_claw:rgb:joystick_rings/effect_index
+Date:		December 2026
+KernelVersion:	7.3
+Contact:	linux-input@vger.kernel.org
+Description:	This displays the available options for the effect attribute.
+
+		Values are monocolor, breathe, chroma, rainbow or frostfire.
+
+		Applies to MSI Claw line of handheld devices.
+
+What:		/sys/class/leds/msi_claw:rgb:joystick_rings/enabled
+Date:		December 2026
+KernelVersion:	7.3
+Contact:	linux-input@vger.kernel.org
+Description:	This controls enabling or disabling the RGB interface.
+
+		Values are true or false. Disabling writes an all off frame to the
+		MCU.
+
+		Returns -ENODEV while the RGB interface is not registered and
+		-EAGAIN while the driver re-reads MCU state after a reset.
+		Reads return the value held by the driver and do not query
+		the MCU.
+
+		Applies to MSI Claw line of handheld devices.
+
+What:		/sys/class/leds/msi_claw:rgb:joystick_rings/enabled_index
+Date:		December 2026
+KernelVersion:	7.3
+Contact:	linux-input@vger.kernel.org
+Description:	This displays the available options for the enabled attribute.
+
+		Values are true or false.
+
+		Applies to MSI Claw line of handheld devices.
+
+What:		/sys/class/leds/msi_claw:rgb:joystick_rings/speed
+Date:		December 2026
+KernelVersion:	7.3
+Contact:	linux-input@vger.kernel.org
+Description:	This controls the change rate for the breathe, chroma, rainbow
+		and frostfire effects.
+
+		Values are 0-20, where 20 is the fastest animation. The MCU counts
+		in the opposite direction and the driver inverts the value before
+		writing it.
+
+		Returns -ENODEV while the RGB interface is not registered and
+		-EAGAIN while the driver re-reads MCU state after a reset.
+		Reads return the value held by the driver and do not query
+		the MCU.
+
+		Applies to MSI Claw line of handheld devices.
+
+What:		/sys/class/leds/msi_claw:rgb:joystick_rings/speed_range
+Date:		December 2026
+KernelVersion:	7.3
+Contact:	linux-input@vger.kernel.org
+Description:	This displays the available options for the speed attribute.
+
+		Values are 0-20.
+
+		Applies to MSI Claw line of handheld devices.
diff --git a/MAINTAINERS b/MAINTAINERS
index a5b2219bf508..3cab859e822f 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -19070,6 +19070,7 @@ MSI HID DRIVER
 M:	Derek J. Clark <derekjohn.clark@gmail.com>
 L:	linux-input@vger.kernel.org
 S:	Maintained
+F:	Documentation/ABI/testing/sysfs-driver-hid-msi
 F:	drivers/hid/hid-msi.c
 
 MSI EC DRIVER
-- 
2.56.1

