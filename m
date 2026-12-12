Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797118337;
	b=iL9ionlVxSpD2HhRArcg3nadmL3YvBqERFkpqwvQwyocqQBXgjn/TUTtUfRpNohIZ91X
	 Kxf3zTGq8AxWknGyK/99Etq8RPHEqJgGfxixUGZrOR2vdht2nbSxX8ViDYvXAJQ+ViGP8
	 IE5laT/jCrwkRN2XB3gXAi3lIDOwI+vWuFZWicoKTvdnma/dSOlT6nlZlSML5gVZEM10V
	 ciKvdhVGRaflEUQjnIkoMJUttvKOc8xCHogMekMeS866QmMKX0B6UzPPkvrjshYZZnsUv
	 m4muSDSqUrfm8HsTdo6cEJ9stL3Kn7RZZ8fltQaEPftnNrGQNgPdbbeIokwow9eS8Bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797118337;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0wNaE2M5urJccNCJ6Tb6EuqrI2Q7L9QgcfE5Db07W28=;
	b=NUEJaseIlunrNh701LZBLhKMNNw5oxK6xJdt+Gdia1w1TQRzNbnRjioZ/KSEtyQ1Ki/C
	 cdKlg3TnmXNIanafQRZHyScov959GVJjCDMUQuPyO6XFyVKrm42uFeC8QNHOsiHI7sywC
	 7x59pLTAwAvtHrmM7xRq+X8OpPcT+/fv5m/giXA4nHP4ycIpeVup0DLipqsH1v02XtwKb
	 RENYrKbmwCb1zsNEH8Fv42muWx+ZvIQ9otztDeVJGed6ZpC+0GTS7xMFWaPb0d7BrfkSB
	 B1hoDA/WRaX4865El9v4yCfLsSuw9u/lBtdgsna2vyud0lQbmDXZ7BNuFNa9n7vdUhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S5yPT2WC;
	arc=none smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FE35606A325
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 23:32:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FE35606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S5yPT2WC
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-53644ab1f7bso16615651cf.3
        for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 15:32:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797118336; x=1797723136; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0wNaE2M5urJccNCJ6Tb6EuqrI2Q7L9QgcfE5Db07W28=;
        b=S5yPT2WCZ6jhCj1aoh93x29Cbc0XaHMz8D4jpmkK72pHk0TMAVYxS1/xZFDnjrlird
         2xuJh4oBQOUveMvX4+twlRpMIcRfat6il801tyNdo4zJZwmTSLCPDYqnjj0ChO/tQ8qj
         1DVc0FS2rFFdpFQruTOldtwaiSbyI9f59Hp3AP4j4wPu2qiJIUsswc/9lJiQI8DgLr9C
         ztBGyX4qWr8NLTi3/bYmxWvg+X3NgRVyNcJ3wKukaGypGJnUZFpAXVTziNMUrJG95jDU
         i7lidQZnHT7IFDmvj3vdS8jVLoJtNMBI0y15Hq2jI6ZF27vRg5Qqrp7zRqdCOP6SHj84
         KDHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797118336; x=1797723136;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0wNaE2M5urJccNCJ6Tb6EuqrI2Q7L9QgcfE5Db07W28=;
        b=HZP73rFFfBQ/TH6LXS0eRNc+Xhv4ZMG/+N7VXB7O/m1syHkbIyvoP9UY1vc3QrJRjM
         MOTQd59FptkGyNveTtb9LOKe3QZOrM8+b4s6j5H32t1vqQXYK2dymMqI8TVO+K1V4Hcx
         20h7n5BWGxRhfxx3lMckiE98/vxZushcxOoR/qJ5ox1tb12g1dFtgEeENM24KrZ9n37m
         Gfr+LEsy64CDnU47ouUuJyjfwfDzndFKYsjKUgYBZmb1G2bITe+zMVEIsYbyTeKzzrFy
         9d/LwB9EgbSluf+Tq8z2TYixTGagu3UvsdQDvCljnMuF8a1iaseQk1yrd0z58QfNAdXC
         s+TA==
X-Forwarded-Encrypted: i=1; AL+hErH5/bevEnCs2GUc8wzC412TnYHICdRnumHgNq1cGmTq08iHX1tWPVYQ+CGDLKyyDPqKFdvKufkre7U=@vger.kernel.org
X-Gm-Message-State: APuU4Z/bhqs8qDBv/GrcI7kb9Zqm8T9PGZJ+EmMEEso5hFYXTl7yBEuT
	oOEyNdKAQ74B+i7gdC4Qlg7/TxOJyAUVgU5YxAEkKjFzw4b1Q3iZbRxq
X-Gm-Gg: AZFdTZc4IhSv38svgrR+49pZcp0NKJhTE7svshZDa9mJxTc3HJvsENVKhHdBSkhJSOV
	WY6OwVZ9R/3PVjKRr1DpVA2sum8BShoNIqb4sjHwKw6uYQVtBOo0mPaSBRFbT2AHqXzdOLyOUlx
	hO3Cb534WXEEtRKpN2VOuiPKdDHRnfPNdOFmmFBPQ7l95SG7O8QJlyGD7lxlCMo6eh7mPbXra18
	cN2HkLxxD1ouWc2i3BTPPxyDgHQbpWpwjcjP/xu0CXa91G0aJRxXR04v7gRfYUL3ENiIGAUmm16
	9N2sFEI3gzq1mHlLT/GPajFeqWyyBOrKk9Fd+mh5FDJri99CYgeV5yuMhi8NvDw+BWLEFeRAyxo
	IIRMKJc44+/vaj7+uLsvuEbxgUB3w/qM+q47Onv56LH90nogTl8ShgsZYPNYT0W6qVaPhQwa0kc
	L4MjMCpg/5V9Aw+vup6m2SrCmfNS+yKJyybA5MNa/jbk6Bmvh0UBYEpSzn+9XwvChOjI//1BBpR
	epFvp2ten3i7+ARQDpauwxVU05j+/PlGx+Q0KMcCl2ekzG6Pw6rAomK07TxaOfoXgbr6J29EjJ+
	Q/PKi32yR+uiwcypZayGG7cUO1Yf8Evn9nCIrmlIcHlo8RbkT9u0lwOd7VyZvdlKh5vwhutBcCE
	7Li0Kv2/m6+ncwpptWnFUW/ga0W1PhJz8SMOesZfWKA==
X-Received: by 2002:a05:622a:7593:b0:55e:af3a:ff5f with SMTP id d75a77b69052e-55eaf3b033amr23689481cf.5.1797118335920;
        Sat, 12 Dec 2026 15:32:15 -0800 (PST)
Received: from p620.localdomain (modemcable175.9-80-70.mc.videotron.ca. [70.80.9.175])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9240795a514sm1458686d6.3.2026.12.12.15.32.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 15:32:15 -0800 (PST)
From: Alexis Cuglietta <alexis.cuglietta@gmail.com>
To: aiyengar1990@gmail.com
Cc: badhri@google.com,
	heikki.krogerus@linux.intel.com,
	gregkh@linuxfoundation.org,
	linux@roeck-us.net,
	heiko@sntech.de,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v3 1/2] usb: typec: tcpm: Don't cut a pending state delay short on a re-queue
Date: Sat, 12 Dec 2026 18:31:22 -0500
Message-ID: <20261212233122.2815174-1-alexis.cuglietta@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261126-tcpm-attach-reboot-v3-1-1c97dfa5024a@gmail.com>
References: <20261126-tcpm-attach-reboot-v3-1-1c97dfa5024a@gmail.com>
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

Hi Arun,

I independently reproduced the same TCPM timing issue on an
Orange Pi Zero 3W (Allwinner A733) connected to a UPERFECT
18.5-inch USB-C DisplayPort touchscreen monitor.

The display remained black after boot with the USB-C cable
connected, while unplugging and reconnecting the cable restored
normal operation.

During debugging, I observed the PORT_RESET to PORT_RESET_WAIT_OFF
transition taking only 8 us instead of the requested 100 ms.

I applied your v3 patch 1/2 without modification to the Orange Pi
vendor kernel based on Linux 6.6.98, without applying patch 2/2.

Results with patch 1/2 applied:

- 10/10 warm reboots and 5/5 cold boots with DRM connectivity
  and USB touchscreen enumeration.
- All 34 observed PORT_RESET delays respected the requested
  100 ms interval, ranging from 100.023 to 100.162 ms.
- 5/5 USB-C hotplug tests restored DP Alt Mode and HPD.

One hotplug test still resulted in a black display after two
USB-PD Hard Resets, despite subsequent recovery of PD negotiation,
DP Alt Mode and HPD. I am investigating this separately.

For completeness, the tested vendor kernel includes pre-existing
local driver and diagnostic changes, as well as Device Tree
changes including the self-powered property and a USB 2.0-only
PHY configuration. These were held constant for the before/after
comparison.

Regarding a possible stable backport, I also verified that the
patch applies cleanly to the official Linux 6.6.164 tree
(git apply --check, exit status 0).

While I have not runtime-tested the official 6.6.164 tree,
the successful tests on the 6.6.98-based vendor kernel provide
additional validation on an older kernel series and a different
SoC platform.

Tested-by: Alexis Cuglietta <alexis.cuglietta@gmail.com>

Thank you for your work on this issue.

Best regards,
Alexis
