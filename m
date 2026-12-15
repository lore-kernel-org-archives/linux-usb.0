Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797358380;
	b=q3A/G/r5PXdMrj9i1VJUpkwVuR0YsIuzEnSrdVZuvVjMNxOzepgiwi/QbLfsBzN7EudA
	 exJUUDOD9F05vLwBAYT4x/5qWNJID8oievTOsHocn2YbHCmjapyugJL/IwyAljPX1smVI
	 2sYRlmN0rQmwY3vdVyHYAW2v3Xx1+98CQh2PImuwdED1sIbPbw5LgVqKDGvyMQvxlQ4bo
	 q/muwYLEsa0tnaQv181VsE6Db9EkPVcWjMQsWTg8bs8IDs1wPVUrPnK/Awt07UcHAaLa/
	 aUMuf1ZJkv/vJNVpxyxccgfVFj6Ppk/pRRqOME+ZqNwfWpC1X7r+DA+Rkyn58I7A49Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797358380;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oxQUWls7jM0DuuGzOMoyIL/DrYpYfxxjRGRvYvMOsQk=;
	b=v0c2D2Cz3mVcbxQd4b0A7FJfQWMFw2bYZi5rMiTKSykb/pb5HH2mCiLMqUOkAM9O5si6
	 21RJLpcAuB80MUHBFDC2z+0YDgvsovjSxbL9Rd+Ef34f/99FfiXiJEAoiI8zUaoKzRjeK
	 p1XeN/FYlzxU6rm4yYD2G9AIg6RU2rTovHe98RAkBOzU9SbRWKCbTe60g3CDwbiFycaFX
	 Yp6azjDeRPOxjxo4MfLg7M37FHjqbkvttdTpgOjPTxRV8LyvfjvB14HSg4eD/fWSAemfl
	 MA3dk2rBMrDgJ9Bs+QA2oYcCZdD9vLCmyoWPYGPSW2yMh/tdInMfmkIje2e8PpxLlvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TGkePSaW;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4691C606A686
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 18:13:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4691C606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TGkePSaW
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b5ffcf160dso1050826c88.1
        for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 10:13:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797358379; x=1797963179; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oxQUWls7jM0DuuGzOMoyIL/DrYpYfxxjRGRvYvMOsQk=;
        b=TGkePSaWA9mGqCLxZpnOAjLwsHbiS0ikzBznhDyJGqYltKX/D3Sus/nNKzj9PoiSqW
         x68c4u0NxakTerHWC9mptBK2l+gKElaKKJa5jg6BoL8R402Yto0qoXy46DdR5DfVDr5h
         TYnO6Lnq+UP/V9d+bBFde1CN+Ky7yCEKMRI5WbDPiGu0PNAasx4qXEOr3YGZbdBTawoO
         drRpYwsmQnXqJpDzxLyEX3mYA6LkWiAUXDxszBxjEluhYhsTvUeGX+LACc6lz5swUxcQ
         tKhEO4f9g39f4gEp7YJzyf+BqDID9x+SrBMtPK4K9/NONGYkOAlabCRdClzJp0lWlL03
         cgMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797358379; x=1797963179;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oxQUWls7jM0DuuGzOMoyIL/DrYpYfxxjRGRvYvMOsQk=;
        b=eyDqyAjmClm7FTA6Po0PeYawGyz5dDZ961A0NnfSP8mhy3zWl7z24dpgvmi6hON9j8
         LSzmIC6JI9ddwiklDUKK847q46SfiQOlTEb18wD0qtwIA/A0SAKay6+OluI639tU1izH
         hgxaCQZeurXJK7RbCJofg6E8Jy9xwhb1X8Gpy8O7FkEF5e3K3K9FM83HHOTuMo96+/90
         fv1ORtrRqG1B4quzXlDoXfeXHLIA0qFdTtbdhe7sIBPd+N84BLUKkGXaHMGDMYxKczZM
         U71uqejppA9+4zieVRohMEeK0nmbSDzDz1IZIJD8H+/Tb/JsnLtgzsmFHmZR5EcX7Kwm
         Z0kw==
X-Forwarded-Encrypted: i=1; AL+hErHUelhW2ETbyg5CgiG/A6Mz3GQ9b4+qo1yQ4fHILKzZXVazefKepiuA4Q/1NMAfm+SgKxr0FBe0qIU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFVzQcSWawfDHLtXS4e8/KxMerNZXBCjBTDANTsp+RWySXgkeyk
	7666hbpxfNK2KH1g2Ew/klrPjTql5gjGfnqypR90WX2+iWJphnQSYbEFdL/wYgwC
X-Gm-Gg: AZFdTZfrHjUP30GmgSYmVIS4SxmKUOcJ7Aux1gp+IKYQ4BgPt33p4cuwymQeIyLdv1H
	J2bYH94VUV/MukQMiD7hXLcE4rTpLrK0RBCHr0y8808aZw9It1u3oPkvpC/rVp9cFIbU6Xblp7M
	HzOOiQo/wCne0TSR4SAhZKpq7CZVozPptki0tw83ObwE5jPm8h02s/xC4Yl84D8IZ+gTAK6n0bT
	N4ufTO/r3zjhicORN1xonqSr9PnetWMQ5737D3fHvTXkNcbqrXPWzb/hnwVnxC1Q4m7WILkvUeN
	J0n5mbQYoKHv5KeSU6VObELVdhhM0Di+MibXxdkFpIbIYhqGecWay1rQQg1U16FRAmNoKpc7CEn
	VqVZIJcM5oA7yx8ubalGCoBtfoJayo70bNGSk490E2+9gvjmfT0HHxwNXz+zP++ZmZ2E5in39iz
	uPjzDI4kKwP3EPJ6w7DWII8viZhjQcJCK0AnNihbnFIW6rs2ML+joGjtSOs7FvTzL/5SLuonwjN
	/bNaijY1PuI2I949ygiBlAukxHvtbdb8/ZTV+jcuftiy42TemNLSu7RbjpA1nfiSUyLsouLO5A3
	drUL/uGvx7yPWlRweBRu/t3hSxc29CH5gf2jE1XwHbs0fpayrGjBTo6G6RWkaxRaeB2XAS36F5e
	9GkIzHXW8/qiTCiMR7YCt1MdLH06LqA==
X-Received: by 2002:a05:701a:cc0a:10b0:1b6:1da2:c7b2 with SMTP id a92af1059eb24-1b85e08f8e5mr210360c88.30.1797358379178;
        Tue, 15 Dec 2026 10:12:59 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b784187b86sm5156393c88.3.2026.12.15.10.12.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:12:58 -0800 (PST)
From: "Derek J. Clark" <derekjohn.clark@gmail.com>
To: jikos@kernel.org,
	bentiss@kernel.org
Cc: linux-input@vger.kernel.org,
	kernel@lists.opengamingcollective.org,
	linux-usb@vger.kernel.org,
	pgriffais@valvesoftware.com,
	derekjohn.clark@gmail.com
Subject: [PATCH v4 9/9] Docs/ABI: Add sysfs entries for hid-msi
Date: Tue, 15 Dec 2026 10:12:51 -0800
Message-ID: <20261215181251.742256-10-derekjohn.clark@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215181251.742256-1-derekjohn.clark@gmail.com>
References: <20261215181251.742256-1-derekjohn.clark@gmail.com>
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
 .../ABI/testing/sysfs-driver-hid-msi          | 286 ++++++++++++++++++
 MAINTAINERS                                   |   1 +
 2 files changed, 287 insertions(+)
 create mode 100644 Documentation/ABI/testing/sysfs-driver-hid-msi

diff --git a/Documentation/ABI/testing/sysfs-driver-hid-msi b/Documentation/ABI/testing/sysfs-driver-hid-msi
new file mode 100644
index 000000000000..2f399c2421b7
--- /dev/null
+++ b/Documentation/ABI/testing/sysfs-driver-hid-msi
@@ -0,0 +1,286 @@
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
+		Returns -ENODEV before either the gamepad or the RGB interface
+		is registered.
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
+		Writes are queued. A write accepted while the device is
+		suspended is replayed after resume. A write that fails is
+		retried a bounded number of times before the driver gives
+		up on it.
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
+		Writes are queued. A write accepted while the device is
+		suspended is replayed after resume. A write that fails is
+		retried a bounded number of times before the driver gives
+		up on it.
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
+		Writes are queued. A write accepted while the device is
+		suspended is replayed after resume. A write that fails is
+		retried a bounded number of times before the driver gives
+		up on it.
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

