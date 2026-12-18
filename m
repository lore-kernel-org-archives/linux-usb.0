Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797558366;
	b=1zvYQUESWo7Z+nhbDjzGqXYDdvAOWPY6oANc1mNaBRBHqKDZjVjRYw7CTbeVwSImnszB
	 trrsEODmxSzWijW3Al1avx4drjWjnVSLEJBjwcyk1EIPvMkBWLLRBqKu9F4a2FhFWfXSk
	 BJgkI5WsV9rKb5eEF9R1vg/j2xOTbPTVU/OF0b3c5F9wLJbINpfec5iAlcQl9ogKBo2Dl
	 Dk0YuHyr+bCaH+BGCr8sW6b8jMZ+/JOhYoKioQ7DiS4ZFTjpI0g2YjYf8YgTx0JFLLOVP
	 e+CHtCuAIlz0CswsQOzI8woyerVQAztv4Ep+AxJbocQCGN9q3SmA2dS+N3p3c6uaHGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797558366;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bYpDtlgGMI+JZY6qkt5/flC6viJbLNXtXjWs0OLS7sg=;
	b=zQ/vFm5DvdN464732ozKiBpFE/t/xBh7oxejiNfIdc8WPdDIoTFF3Bhzl9AXxg1J8wR4
	 cbYswz3IpL5TbBg9xHxQlHvNPHV/VKGmck2OlHSbCRIOLaKwM4lDpjArBLh7zhozo6rsM
	 QpzVPD6kI7FnapddIWtono94rUe0bJpClXk33/c2ITcxEutSXYQ43JmcYCqm6ARhbNsjw
	 UBkay1XXMbU07zsO4TZCEMKFIkV4VROJNRej0O2fDyqX3LoU87AlpRLjx6tJmTcNXyPcs
	 dgr/hCKONZBvq6gf91KSiciAztlCuszURyvs32UuePBy0A+2WQvYKPG6BGJEXfNskGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IwN9ZqXW;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1660606A32D
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 01:46:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1660606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IwN9ZqXW
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38692f62b22so2528010eec.0
        for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 17:46:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797558365; x=1798163165; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bYpDtlgGMI+JZY6qkt5/flC6viJbLNXtXjWs0OLS7sg=;
        b=IwN9ZqXWbN/FacXBbwdOsdeJBiloJIJN1qDlkfw+Lk/Gz1oUa6Qhe0PDDYdWo69QTc
         dg1oAxaDX2KsPU1t4TLOsJ/N/+Abhi5aj9WhflhZw+I0LGec8HAKLNhMDsQunhwy2P0g
         wfQACZfBoGZ9umzABf1vVen8JA3dLvZFhxZ2UyHyrGNPJq4xRUywBrauXPTeOhPavXCg
         smao5pfIjzLcyeQpAsgUj9SWgkOlu+flpLURUJ6rUH7WgAjLY7MGcLRmYds5DbtHYK8R
         ij+haZgxLzRrxZWxKlwJrJsvCnxRI2p8EslG7eyxfovB+/IsR01/VeGdOqw/dwbOg3Vi
         gYFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797558365; x=1798163165;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bYpDtlgGMI+JZY6qkt5/flC6viJbLNXtXjWs0OLS7sg=;
        b=dPUvFBsPKiUCFUqLwR8nKEXE4lErfZrbvmAmecxDqGx4NyR8jKqw1JdpMn5gKvf6VF
         YyX8NVMTcze3jw9v3UO3eDXaUSMMSeKcDgqSpyagO4eUNrxrdF9gOwwCDCcQkHcejoz1
         QeyI4G1R6uY+lo4jjwBoH85tyJkxc0nsNj3tQ6TzGE2ktPnpKV3q8Gv0kSfeiWo7AT9b
         GEUiFViOmCyQ7+H0VLPKTuANOPkuWkQ1x3Mhv0Y4/IWGKlYLdN4OHsXCEwL2T8lvafUv
         ua6sQHKvuTQjK1mzHhSpgwH7gnkUjN2OVstaI1JIS1DBkhEH010UQpujk3bdzgs9dalB
         i2lQ==
X-Forwarded-Encrypted: i=1; AL+hErEZB4vJpiMIqM+2jZDObuRvChAmgZDS9yFcwlplVajoxjss4UkP+LiE0O8fnvyVv+mEzVa5ydX81zw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEg+wY8Xu4ZGchYvTa4vAgd/scW+4g1juS11QET4KwZqKT7N668
	pi7ehVjQLDThvyWavylQHjlBf4u0ync5arjLenWpft4P3pLMdlEgoyGj
X-Gm-Gg: AZFdTZd0tZ1fV+fl59Cy99a08Om6gtyHAz2pSBnz7hSZP3eRYIcX52O1C7K2yY3IRcJ
	1nP15PzvlcCUnAW8zr/JJShV3iRClb5ymBofNzs5SVSroGMcBzJM236RiiJVkVh7LLJVvZ6pqvi
	LETgT17+9WcFwikv5xsMrdoIrUsb748nVkusgryzPGC9etn/8MqgBWBBtOax9vIdec8l9OEOdnw
	+0PxxxxmPp0ouI69dNm0rOJ0YaCKvWUAOGq0thCmFfcceVIduKNjQpiHR1IjTculQTv376mxDVC
	QoeAl8DlNQXjG78N5zkFR6GeqpT87cloJ0GvSEqUdfTsOWpusD0lOcxy2fnxtfge1xNuLxiFw1W
	ptntxuWQHU5gMVyxVmTBpXxyzg+uIM5BrHyPtKRUzKM6eHrofXOngp9tZON2Ip9WBejr9YOkzzj
	mcMdMb73/iezAW2dVf42qAH79XQxQAOJPxgGMWC8XTD9t7mjmalmeLJtQn2iiLJr4frABIdO9NA
	ki76OY+JAoF77R1jLxlsdPM8dvEYIGv5Zj4eJruI7UyIniMJlVX/nQBRd3msMHC257ZRw22dOHu
	SY9AlfrpyggKT7h5X3ZFK1iO1sKf4FkRmaF75m3IDKvMZd/WJvb6SoPga4/VcXbGnO/WlDkBuF4
	tj1GkII3EGNvsyWxa5ozIHQqVjH5c+qhhE8IEGWHWR7o=
X-Received: by 2002:a05:7301:5f05:b0:387:6345:48b0 with SMTP id 5a478bee46e88-38a72669091mr5235559eec.31.1797558364751;
        Thu, 17 Dec 2026 17:46:04 -0800 (PST)
Received: from glass.grouse-hue.ts.net (c-24-6-210-195.hsd1.ca.comcast.net. [24.6.210.195])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a6622fc84sm11986322eec.23.2026.12.17.17.46.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 17:46:04 -0800 (PST)
From: Colin Miller <jearil@gmail.com>
To: superm1@kernel.org
Cc: acaringi@redhat.com,
	bhelgaas@google.com,
	gregkh@linuxfoundation.org,
	linux-pci@vger.kernel.org,
	linux-usb@vger.kernel.org,
	mathias.nyman@linux.intel.com,
	michal.pecio@gmail.com,
	niklas.neronin@linux.intel.com,
	philipp.plocke@delta4.net,
	rishabh.jain1198@gmail.com,
	regressions@lists.linux.dev,
	stable@vger.kernel.org
Subject: Re: [REGRESSION] xhci: poweroff warm-reboots on AMD B550/Cezanne since "usb: pci-quirks: always assert xHCI OS ownership"
Date: Thu, 17 Dec 2026 17:45:19 -0800
Message-ID: <20261218014519.33726-1-jearil@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <6162c0ea-22c8-423b-821a-ece4e3a1d809@kernel.org>
References: <6162c0ea-22c8-423b-821a-ece4e3a1d809@kernel.org>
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

On 12/17/26 16:38, Mario Limonciello wrote:
> OK so we still have a refcounting problem then.  But this is basically
> the direction I think we need to be looking to take this patch back in.
>
> We need devices in D3 at shutdown *somehow*.

Before this comes back, here is a problem with it that isn't about
shutdown: on AMD 800 Series chipset xHCI [1022:43fd], UVC webcams
stop receiving any frames while the system is running. Reverting
5550405351199 on top of 7.3.9 fixes it, so a fix that only changes
the shutdown path would leave this broken.

The camera enumerates and VIDIOC_STREAMON succeeds, but VIDIOC_DQBUF
keeps returning EAGAIN and no frame ever completes. With uvcvideo
trace=0xc98, the driver selects alt setting 8, allocates 5 URBs of
32x9216 bytes, and then logs nothing else. dmesg fills with about
1000 lines per attempt (stock 7.3.9, Razer Kiyo Pro on 0e:00.0):

  xhci_hcd 0000:0e:00.0: Event dma 0x00000000fe068670 for ep 2 status 13 not part of TD at 00000000fe068660 - 00000000fe068660
  xhci_hcd 0000:0e:00.0: Event dma 0x00000000fe068680 for ep 2 status 13 not part of TD at 00000000fe068660 - 00000000fe068660
  xhci_hcd 0000:0e:00.0: Event dma 0x00000000fe0686a0 for ep 2 status 13 not part of TD at 00000000fe068660 - 00000000fe068660

The same happens with a Logitech BRIO on the second chipset
controller, 10:00.0. Kiyo Pro: directly on a root port, 5000M.
BRIO: behind two hubs, 5000M.

Reproducer:

  ffmpeg -f v4l2 -input_format mjpeg -video_size 1920x1080 \
         -framerate 30 -i /dev/videoN -t 5 -f null -

Fedora 45 kernels, both cameras:

  7.3.6-300.fc45                        good: 140/144 frames, no errors
  7.3.8-300.fc45                        bad:  0 frames, error flood
  7.3.9-300.fc45                        bad:  0 frames, error flood
  7.3.9-300.fc45 + revert of 2d181665cb good: 140/144 frames, no errors
    (2d181665cb is the 7.3.7 backport of 5550405351199; my revert
    makes the same change as Mario's revert patch)

Fedora went from 7.3.6 straight to 7.3.8, and the backport is in
7.3.7. The revert kernel is Fedora's 7.3.9 source package rebuilt with
only that revert added, using the same config. On the revert kernel I
also ran 3 captures and 30 seconds of 1080p30 with no errors.

No boot logged "xHCI BIOS handoff failed", so HC BIOS Owned is
presumably already clear at handoff here, as on Philipp's machine. I
can't read USBLEGSUP/USBLEGCTLSTS from user space (lockdown under
Secure Boot), but I can run a debug patch that prints them.

I haven't tested whether it's the bit staying set, or the write at
handoff, that breaks streaming. Michal's set-then-restore variant, or
setting it only across suspend, would tell those apart. I'm happy to
test either for streaming.

One more observation, which I can't attribute: on the revert kernel,
the first Kiyo Pro capture after boot timed out on SET_CUR probe
control (-110). About 30 seconds later 0e:00.0 died ("xHCI host
controller not responding, assume dead"). After a PCI remove/rescan
and re-plugging the camera, it worked as above and hasn't happened
again. This camera is known for firmware hangs, so it may be
unrelated.

During all of these runs the kernel was
tainted (P, O) by the NVIDIA 620.85.02 module. I can retest untainted,
or with a vanilla or mainline build, if that would help.

Hardware: ASUS ROG STRIX X870E-E GAMING WIFI, BIOS 2004 (01/28/2026),
Ryzen 9 7950X.

  0e:00.0 USB controller [0c03]: AMD 800 Series Chipset USB 3.x XHCI Controller [1022:43fd] (rev 01)
  10:00.0 USB controller [0c03]: AMD 800 Series Chipset USB 3.x XHCI Controller [1022:43fd] (rev 01)

  $ cat /proc/version
  Linux version 7.3.9-300.camrevert.fc45.x86_64 (gcc (GCC) 16.2.1 20261029 (Red Hat 16.2.1-3), GNU ld version 2.47.20260726) #1 SMP PREEMPT_DYNAMIC Thu Dec 17 16:58:35 PST 2026
  $ hostnamectl | grep "Operating System"
  Operating System: Fedora Linux 45 (KDE Plasma Desktop Edition)
  $ uname -mi
  x86_64 unknown

I used an AI assistant (Claude) to help analyse the logs and draft
this mail. I ran every test above on my own machine, and the numbers
and log lines come from those runs.

Thanks,
~Colin
