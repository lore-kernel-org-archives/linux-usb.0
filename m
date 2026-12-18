Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797571746;
	b=HypBhFBJEmqsl95gvSDEz8cjoyNQVkm4kKaGOlt4ZmwerR02OShcVOEp9aK50CRz2+/a
	 MjswMNusSH8og5pe4Lb9fsrK+2kQBLKkyW3O5Rj9u9WcYieepKyukRe6IU+k0XszU5puR
	 QSI1QiNiIRW+k4auppxRw+smgI0yehTNkiJTeS8V6EwWhK0l5LRPoX16yebx1Nbgv6D3H
	 i3rVdO3f6aiMmUf3EoDmqMLUBupowd+SX23qOzZVbwLAjGPY9d/u3MNdr0dUsmRmCM0Sh
	 Kup1cQD+RA9QK9FDDPkd8EDEgxDpOpgUJTP1NRzyfm2BQOEnsESAj1NPHUBeYe5b1/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797571746;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UOSu1UuYy7J/S6sVlNs+JRCGWXS9sWigEDla2eTvduA=;
	b=3Kjjkv9KGSPMY2oJxeuML/GPpWZi5IS5tR1oyfxBEdqLDujG17wzpDDzYQp+SXWoGEB/
	 0jgEdt7HUHqjds7+kXTYriT/5Wg6lGuhkvkxAqr6/l4Quqs3QxIeAr+1iR79lBgPXJpva
	 2GDudj6ipn2m2JvxvEBDLwKpt/uHkSKl04lI2HthGkYmL2k04Mya0gfGiLHcV0VmLqKRf
	 HJUofPjW0bBC28PxcRL54RzfVJbaO2vVRZNeft6Q4F+/omJQvmt/5GjMUp2qclmKb06Zl
	 msrpTKDHbYNhiE0RAz8aETOYAg8axVIIjkGdA5gpl2QZUsy8GKEptCWX0aO4OUz8i3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c4t2ATGP;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0E8E606A69C
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 05:29:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0E8E606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c4t2ATGP
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-15ea896ddc8so1955978c88.0
        for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 21:29:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797571745; x=1798176545; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UOSu1UuYy7J/S6sVlNs+JRCGWXS9sWigEDla2eTvduA=;
        b=c4t2ATGP60S7mhvFoGXdWiymda/5tgC3xTyx4buiK1k5tfJckbzpJIHYWIefECBsfm
         ohPwHMAil+1PC6T+n/oFITKs0gTk6bhhkIyCrl1XbKP30tnic/ALLV9CaP+AJmVVLIsS
         sEUQ7l9qjor6RL/6Rp5uyCu3DgEfVuA86C+Kvgt00h/eXPyodmziBG/hXrmRKbde5+sN
         ewmACBpNFIxcjBGTPULliP1Zrt/Q3DANqb7RoR/K1dyaHDsFb1/Ab4730GLSl5ujQyJv
         4KnbRMPDpuRsVX9SzpYAtB9FClwWQpMgieUiPWw9hZAxWLIC1aOJhuuyxfAqGjZN7i8z
         iOsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797571745; x=1798176545;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UOSu1UuYy7J/S6sVlNs+JRCGWXS9sWigEDla2eTvduA=;
        b=XTvnBRZDv6x/ooDDd+zPNFdOiVMbnf5VQBD/7XiFanR2TXG2zr6vQHz7df9GOHKLGO
         PlhRag/+BA7iT173zabT9ON26ne4i166ayAlrAcXRZRVqsqTTJ4j1HONKzoghqENmKPx
         P5I3VcZAFy28r2jhKlhMmaVw+K4ZlwjWX5m2SmE5MrHFAZILgKNFb8sUF53/SHFIrBPu
         NKsBuJ/OZ+vbE3a/PlfZFdiyWg4T13risjty+CxktvkHbley+OSeowl9HmigL/eue6+4
         wUWk94NroCQsxDMIjUpr3DpYGAYEkYgIIN9K+1jTPFHQB+LFqiEN+Du3qN1pmGMpXtX6
         LeJg==
X-Forwarded-Encrypted: i=1; AL+hErH3acUja4F3Zfj3FJpg7yn7CDn7IMx20v7a3ETKJaUGO2tEITsZvU2Q59alDovBH0drK44mWaQPL4k=@vger.kernel.org
X-Gm-Message-State: AB4q+uElEKrLbJXU7Y9g4OHvquUTElfXR0LV1C+0dXTY7bXKNuZfV305
	0uD7g02M5oTBdz186yIxz+RF62Oe/k5YrTc+2wTVi3Tyi1mSVAxAaxMW
X-Gm-Gg: AZFdTZfwDuxeSuU73pORkylAdRTDmvqKZKYfnPCtXlrKJZXmDiQf7iD71sR1ofyLxuU
	84le/p5hFKyh5BGI5g0WWnQmD7TYrTAlWI/hJRyCS5KWJOBPjq1UH6S56SveR4K7EUcMpy8rsEh
	JJ8aRqDhojpzE4T/vCJ2XT6ZpXKn4Hv4pilXfdby1rWMU2HHgsANiVBypy0z7shM/p2/iQy0aVe
	4f5jk4q/mZipeOPhZ8CLgtNXEwU8avFCeSgcX3J96EwIVVgGDYC4vXYLPwT8azIhwZNpHnfAE4u
	0JBfb8yjpg8Aq7NSwtzpKr3R4Idpz8gXPxAN8qJCt/s6zCplg4VXByLdZkuGbcjdWYhuogysXqr
	2RZ3A9sRYYrB+jMEjR5pDgvGdtEDk+fyu84pBQvFCkSGN62WVBzPicqs/pQZeR3CUwsDNeB5Z+1
	EWvVoy/5YHJvL8AEsCzcq0UkjCeOHDcpdft0Zu+mlCllYejeU+IvkYzC0eUoWRGWUW+6H7agh2n
	24hpvl6FoL+jFh48NatfqCwYGiw9JhI1zLMuN1vfqN1sjiN3sZOh71INMpATd4FJLSzGo4CtF8k
	T9hnoIkW4wYTETZg2Tu7uuEqYqikNSd9qHjxFhNyk+3fsoTDqZ4qayyIjPE5AxlG1qUmFZ+FN1+
	AoMwCiULu9K6rxy+DpSneQ9Uy79P1Vr/5tl0syGIrA/+xZALKWGY=
X-Received: by 2002:a05:701b:4188:10b0:1b6:2e5c:5464 with SMTP id a92af1059eb24-1bc083278b4mr4083299c88.18.1797571744700;
        Thu, 17 Dec 2026 21:29:04 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b784187b86sm22618881c88.3.2026.12.17.21.29.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 21:29:04 -0800 (PST)
From: "Derek J. Clark" <derekjohn.clark@gmail.com>
To: jikos@kernel.org,
	bentiss@kernel.org
Cc: linux-input@vger.kernel.org,
	kernel@lists.opengamingcollective.org,
	linux-usb@vger.kernel.org,
	pgriffais@valvesoftware.com,
	derekjohn.clark@gmail.com
Subject: [PATCH v5 9/9] Docs/ABI: Add sysfs entries for hid-msi
Date: Thu, 17 Dec 2026 21:28:50 -0800
Message-ID: <20261218052854.3224704-9-derekjohn.clark@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1797555152.git.derekjohn.clark@gmail.com>
References: <20261215181251.742256-1-derekjohn.clark@gmail.com>
 <cover.1797555152.git.derekjohn.clark@gmail.com>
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
 .../ABI/testing/sysfs-driver-hid-msi          | 293 ++++++++++++++++++
 MAINTAINERS                                   |   1 +
 2 files changed, 294 insertions(+)
 create mode 100644 Documentation/ABI/testing/sysfs-driver-hid-msi

diff --git a/Documentation/ABI/testing/sysfs-driver-hid-msi b/Documentation/ABI/testing/sysfs-driver-hid-msi
new file mode 100644
index 000000000000..b045699c5551
--- /dev/null
+++ b/Documentation/ABI/testing/sysfs-driver-hid-msi
@@ -0,0 +1,293 @@
+What:		/sys/bus/usb/devices/<busnum>-<devnum>:<config num>.<interface num>/<hid-bus>:<vendor-id>:<product-id>.<num>/gamepad_mode
+Date:		December 2026
+KernelVersion:	7.3
+Contact:	linux-input@vger.kernel.org
+Description:	This controls the operating mode of the gamepad interface.
+
+		Values are xinput, dinput or desktop. A value the driver has no
+		name for reads back as "unsupported".
+
+		A write also carries the current value of mkeys_function, because
+		the MCU takes both fields in one report.
+
+		Reads query the MCU. Reads and writes return -ENODEV while
+		the gamepad interface is not registered and -EBUSY while the
+		device is suspended. Writes return -EAGAIN while the driver
+		re-reads the MCU state after a reset.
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
+		Values are macro, disabled or combination. A value the driver
+		has no name for reads back as "unsupported".
+
+		A write also carries the current value of gamepad_mode, because
+		the MCU takes both fields in one report.
+
+		Reads query the MCU. Reads and writes return -ENODEV while
+		the gamepad interface is not registered and -EBUSY while the
+		device is suspended. Writes return -EAGAIN while the driver
+		re-reads the MCU state after a reset.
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
+		mapping. Returns -ENODEV while the gamepad interface is not
+		registered and -EBUSY while the device is suspended.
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
+		Reads query the MCU like button_m1 does.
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
+		Reads query the MCU. This attribute is only present on firmware
+		that supports rumble. Returns -ENODEV while the gamepad
+		interface is not registered and -EBUSY while the device is
+		suspended.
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
+		Reads query the MCU. This attribute is only present on firmware
+		that supports rumble. Returns -ENODEV while the gamepad
+		interface is not registered and -EBUSY while the device is
+		suspended.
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
+		-EBUSY while the device is suspended. The MCU reloads the
+		profile stored in flash, so settings that were never written
+		with commit are lost.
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
+		only this attribute makes them survive an MCU power loss. The
+		enabled attribute is driver state with no matching field in the
+		MCU, so it is not covered on its own, and disabling RGB reaches
+		the MCU as an all-off frame that a commit does store.
+
+		Every write is a flash write against a limited device lifetime.
+		Write it once when a configuration should survive, and not after
+		every change.
+
+		Returns -EAGAIN while an RGB update has not reached the MCU or
+		while the driver re-reads MCU state after a reset, and -EBUSY
+		while the device is suspended.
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
+		Returns -ENODEV while the RGB interface is not registered.
+		Reads return the value held by the driver and do not query
+		the MCU. Writes return -EAGAIN while the driver re-reads MCU
+		state after a reset.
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
+		Returns -ENODEV while the RGB interface is not registered.
+		Reads return the value held by the driver and do not query
+		the MCU. Writes return -EAGAIN while the driver re-reads MCU
+		state after a reset.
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
+		Returns -ENODEV while the RGB interface is not registered.
+		Reads return the value held by the driver and do not query
+		the MCU. Writes return -EAGAIN while the driver re-reads MCU
+		state after a reset.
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

