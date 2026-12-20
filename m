Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797768379;
	b=zd2UviT0hlVkCyYhXNMv/bwE2WSLEfBfefoD5UR+S+cR86DSZZQU73TwU3rAuCppH4bo
	 c/jynkoap/pJ2VS9wJA9BFbWmkgvvor0CUYKtc8+KNEuT7l9dXhQCq8Wn6QwZLYoNtmRG
	 qHguFOzuG3D6Fw6xxsxNlZ8nqbS30CxbHjoJ1IOeO+o6cp8SjBgO9bs5EHsuMGsZi8OnC
	 Okf7rST76iXYv3PlTBcCfGC0yHvX4P2ehUgWaNTtqVPqHNlsPfmI9KKtL6z7Myv2IO6fK
	 Eyl5Y1O+zis3XODEJoyhYeAxPzHtmeSL7V+DJPaA+bUwsqoBjhA+O8W7CEnZ9XF6aag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797768379;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kns1tFrkSkJTc8BXDcsB8Bm+Jq7NEqIkFd/tanQxxHw=;
	b=3UPo+lifOMUo8tf8ieJANSUVOtav6C+V8AcffkCAeTXjhMycC7494vcoOcaj0tup7eh6
	 6ONQGFUY1Ao/tudQg3nGexUxpDnOZFacPu3EBFFHw08dJsy9OICzZGMH0UkyMdFOcoX0q
	 JBWK8aGJlPqIzWHvUxnJpWmUYeHr6VjU9z14cZt1dVKhf1Zj/u3F4iPxl7mNkOdGNzXfL
	 B0516um+cDOdtq+8k7gyOdB80x8a8m0s55zlE78C1YmWTHJTiIepSIIobS0hCnNDNJJ03
	 aUlo++9f/9Gb6LyVQGx8HM26zVxNbLWk7w77s8D095PFeE0UIp3UzOOUP2hQaf61O/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ADxJ0VPp;
	arc=none smtp.remote-ip=209.85.167.41
Received: from mail-lf1-f41.google.com (mail-lf1-f41.google.com [209.85.167.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0CCE606A31A
	for <linux-usb@vger.kernel.org>; Sun, 20 Dec 2026 12:06:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0CCE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ADxJ0VPp
Received: by mail-lf1-f41.google.com with SMTP id 2adb3069b0e04-5c57aa60091so1012917e87.2
        for <linux-usb@vger.kernel.org>; Sun, 20 Dec 2026 04:06:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797768377; x=1798373177; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kns1tFrkSkJTc8BXDcsB8Bm+Jq7NEqIkFd/tanQxxHw=;
        b=ADxJ0VPptMEfWxLV+6BFuvevomFwjrEm26XU47xKtU/fRuBhiXEEV5s9zraSE/qnCz
         W+l+hCRRQ6gQ3M1/wTby9e6nGTIRBmYmNQ+WW1PiIY0RbLkdpwqlZqJl9ty2w4vtmyH1
         riw8vL9p4XUNdfVfnMSRZKk46aUrDMKZ2XPY3U2K/LNmaJqT3BikaAFF9LTrNC6wi+wj
         l/jdEpe4w4939NW9jYlwje8OdgaKWVJGXfqNNTCqNfV03yuP9Y7kyi4doeXwsF+wuwl6
         CAJteAHyuFg0c0XejALC+gheHF+/pfey3zaeS1qw71/C7UJnK946ElwnhqmZrIfp48ud
         16Mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797768377; x=1798373177;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kns1tFrkSkJTc8BXDcsB8Bm+Jq7NEqIkFd/tanQxxHw=;
        b=GDN3RIyk/9a2rHwWeNVhS88i8guzlzUZPripSKy46/Ycc0oLVXMPiJacGzIzenPDMa
         qV5VGpZ9tVf3djdyaBOOuFQ1nUBScPHP9kcFYb0/u/F+4/IPPc267gPhAYJ4wIHjnrZg
         hDNADLu7A+lIChYr6YMuiIA9bL5vdWlq1f2gl6OJ2T8FPQEC7JwXvIoO6pF6C6D9auh/
         35Q2tapeiTriPY9xMoOy4azkx2AuQMwBlFxuYA5AoFA17hkoZu/gWKwNhbWuXkQDpGGx
         qTcrkHGbvbOI0M8j5ldNls6VB4AM812+BxhsJSe9zF/IALqUEKnrgj15SQCcMHgsndeq
         5L2A==
X-Forwarded-Encrypted: i=1; AL+hErGdAGJ76wmUfwCkPB5VpKjD9YstIHW/JClg2Y6pl0FHD3wocLmNf5O2JEOBID/nwzv6yH5TiJtCY/w=@vger.kernel.org
X-Gm-Message-State: AB4q+uE15d1BPIF0dpLm+xZFzR5kHXl7oUq513Ug7Z/gSZ+i7mFS6Rfd
	vLirRTU9PzDR8pvGAuqmGvWYjWheySaym/uWLjzuO9v1eiEN7xGHTj9V
X-Gm-Gg: AZFdTZdPMPGhJpwZ+qYGl45cte5jrmij9ZWNa1ftAcqvs/5oW6WR5EHuJ2PYkyVMUNp
	eGlVA59rSItOoS5Z2JoFTYJDJyd6tJw/l8SD/ZWsRbgqaUnKavpP1H5MD3l/mDq5RLvQNvRXc9Q
	PlWjivu4pUN2/Wl/JkvLoljWYMKp+Hr5b/UrNVMJgx89Ae/e35/bU6CJQn+a+JIl6simx0TnKHg
	TE9pEAMkblQW7d2wQjKrOq4EnBO2jKhmsy3F7nRvmTroFjxqn6/3c+KWWdDVt7GpU5RpEPY97Rh
	DHZDgPbjnHR2nHN45vQntJ0KwSJTnPKw1LW8HbrU/fJoNercniwqf484EsykglG+pFng7bUsEzo
	ZRdmfUK37MuX/SuRqBIDvGuaqL784Pn7CClSMr+aQg2azXyfIM7J0VfVHT2lfvNPSBE6lUf30on
	rUvDb4K8l8tiC5rKt/Merxp2moOoQ5vVnmIgPE2k6HgRfkAEPN/HJpn2sG/+UjYuWGWFMwio6QZ
	gK2S/O3YLSUoQ7Ev79f7xISbWNQS5Es+IdFfiQkjyPW4SZcIv0/U75eeKxSIpMtA9CBjXLRATdl
	JggY2Jiwr2yrj88peD0ZTiZd5B0s5CcMi7KpDbb5Q/MgytwcgCSQwusBpYQmivtTxDzqtv+v67C
	xR1g64Fxwb10nCVyNrIXxV8huXBfmI+1bvmVByRfcXGXmHlaQOrYBmvmuefrkobdkk45GGJMKIn
	Lmv/wmcWKSOS03KTRAlZzSVPWHd709bTJy41arwJ2rR+/fDDsDJrAh
X-Received: by 2002:ac2:51c9:0:b0:5be:4754:2297 with SMTP id 2adb3069b0e04-5c580a593cbmr832176e87.58.1797768376612;
        Sun, 20 Dec 2026 04:06:16 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57ea1b4e4sm900429e87.80.2026.12.20.04.06.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 04:06:16 -0800 (PST)
From: Andrey Derkach <gabin278@gmail.com>
To: David Heidelberg <david@ixit.cz>
Cc: Alexey Minnekhanov <alexeymin@minlexx.ru>,
	Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Lee Jones <lee@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	phone-devel@vger.kernel.org,
	mfd@lists.linux.dev
Subject: Re: [PATCH RFC 00/12] Qualcomm Type-C support for 1st generation
Date: Sun, 20 Dec 2026 14:05:57 +0200
Message-ID: <20261220120557.3030322-1-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20260926-typec-v1-0-31adc19f32c6@ixit.cz>
References: <20260926-typec-v1-0-31adc19f32c6@ixit.cz>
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

On Sat, Sep 26, 2026 at 02:40:19PM +0200, David Heidelberg via B4 Relay wrote:
> VBUS support will be added in a follow-up series after this one is merged.
> Supporting VBUS will likely require refactoring parts of the SMBX charger
> support, which is why it is not included here.

With your PM660 VBUS regulator from linux-next (a56804a01dee and the
pm660_vbus node, 893c94f2df6b) on top of patches 1-7 and the
start_toggling change from my previous mail, the gen1 port also works as
a source and as a DRP on the Mi 9 SE (SDM712, PM660). The board DT has
pm660_vbus at 0.5-1.5 A and a connector with power-role "dual",
try-power-role "sink", vbus-supply = <&pm660_vbus>, one source PDO of
5 V 1.5 A, and data-role "dual" with the dwc3 role switch.

- Two bus-powered USB-C hubs, one with an SR9900 and one with a CH397
  Ethernet adapter: SRC_ATTACHED, VBUS on, the hub requests the 5 V
  1.5 A PDO and Discover Identity, SVIDs and Modes complete. The phone
  is the USB host and Ethernet runs without loss (the first hub in both
  plug orientations). The second hub also shows Ra, and TCPM turned
  VCONN on.
- A flash drive on a USB-C to USB-A adapter (no PD): Rp 1.5 A, 23 MB/s
  reads.
- Unplugging while sourcing turns VBUS off at once, back to toggling.
- A charger plugged into the first hub while the phone powers it: the
  hub detaches and comes back as a source with PD 5 V 3 A, the phone
  becomes the sink and the hub's DR_Swap makes it the host again, in
  under a second. With the charger removed from either hub, the phone
  is the source again within 1.5 s.
- Booting with a bus-powered hub attached: SRC_ATTACHED 6.3 s into the
  boot.
- A power-off while sourcing stays off, and the hub's charger coming
  back powers the phone on (PON reason USB_CHG).

On the SMBX side nothing was needed here. While the OTG boost drives
VBUS, the USBIN plugin bit (INT_RT_STS bit 4) stays clear and
POWER_PATH_STATUS has no USE_USBIN, so qcom_smbx reports offline and
discharging and never reruns APSD. The regulator sets 1.5 A once at
probe. Downstream qpnp-smb2 on PM660 also starts the boost with a slow
soft start (DC_ENG_SSUPPLY_CFG2) and at 250 mA until
BOOST_SOFTSTART_DONE (OTG_WA), but neither hub nor the drive tripped
over-current without that.

One timing detail in 06/12: each source attach first goes through
Try.SNK and back, toggles once more and attaches about 0.8 s later:

  state change SRC_ATTACH_WAIT -> SNK_TRY [delayed 200 ms]
  state change SNK_TRY -> SNK_TRY_WAIT [delayed 100 ms]
  state change SNK_TRY_WAIT -> SRC_TRYWAIT [rev3 NONE_AMS]
  state change SRC_TRYWAIT -> SRC_TRYWAIT_UNATTACHED [delayed 100 ms]
  state change SRC_TRYWAIT_UNATTACHED -> SNK_UNATTACHED [rev3 NONE_AMS]
  Start toggling
  state change TOGGLING -> SRC_ATTACH_WAIT [rev3 NONE_AMS]
  state change SRC_ATTACH_WAIT -> SRC_ATTACHED [delayed 200 ms]

No CC change reaches TCPM within SRC_TRYWAIT's 100 ms. I suspect the
gen1 attach debounce (get_cc waits for TYPEC_DEBOUNCE_DONE) is longer
than that. It's harmless here, but it may matter with hardware Try.SNK
also enabled in start_toggling.

Thanks,
Andrey
