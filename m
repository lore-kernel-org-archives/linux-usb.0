Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797508750;
	b=BKq98z/73MAtwsDSUkUl297/aVNUpkeuvQBimDdpnK6V7c0jKXXh/fR2ifiE11Ewwc6Q
	 BP7KGhaxeuLDsSxwyhvP+tcuNqstWUDLxh6RXJ3pUEIiO96CapVlISApJb00/xiwnNWjD
	 sylicaryDq6KInaWSnhqyjQrklzbJaNebdmbGaJP17F/oKEyuZJdFT16O+1WGeY79CkKn
	 eNIOC3QM8NEHixeSWOIxVXpET3GE5r9na5v8+DFZDB96lpTryhibtptYKnf6DrOI3GtMg
	 pFCCv+C4weyp8Y8Kb4Y1BmUAHbG4npZWSWr+VUcJ8xYjtWGAx6n3B38gHVaxIJKl4SA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797508750;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dl/1+IHCdhH7buvCurnryHOV+3ZeJGPJnm5Px5yjl2k=;
	b=uHCwDOQQ8wih/kGO+eSXblocxF/glPEtu6Z7A7ujxS0udwRVW9vzTihf8hRmtDAF/PX0
	 CjSBaoIbgum71VYezayoM1JuzQvn95gUNv2jOI7lPBKmoAW3P/Hpu1M7+2EGYmDjJbSHd
	 b67gqxccDqgTpeZB8bLISfFJUnleCcGucTAILYTrGzMK5lzS54D0y6Z2G1u/m/uwdwHev
	 wBxh5teRFpeh5Brp6JHSqLf9h8eSRUFRGSP4lHV/L1cajYYRIjHfDN4hFbUBsygxgY3u3
	 qNpdqrslBCaPmulupARL7pPQ/LBReMjF7B39SUh+5x4wSJDJWJl1Mpqxrd8LKf9Bidw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qp1ptloK;
	arc=none smtp.remote-ip=209.85.219.54
Received: from mail-qv1-f54.google.com (mail-qv1-f54.google.com [209.85.219.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B2B2606A32C
	for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 11:59:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B2B2606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qp1ptloK
Received: by mail-qv1-f54.google.com with SMTP id 6a1803df08f44-924234c90b7so6005706d6.2
        for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 03:59:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797508749; x=1798113549; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dl/1+IHCdhH7buvCurnryHOV+3ZeJGPJnm5Px5yjl2k=;
        b=qp1ptloK/YrCNneSV8a99dPz8hlb4OXMDSLMc2cHDk1khM6NXErqCHfAEjQaoJmGb/
         ubNWjRx9GGMeW6uLDaCoUozgQJUvFHRgo7K2bY1iGk60LikNCFYzzbMx27zg0Id3R9De
         ynu3n8oY3GcwBZsNOU8Qw9fNaABz93flBWrVcXx+WdC/jy8g4GntWnGRQ1y7SLFNE/tW
         XIJtME3uuxykALLMbtnrpHKTU5MCIrbtWfLXsESetp8GK3URw6HiU0OFG2LJZg/TL2Fr
         oeti4QzVHs7gHyHxi7766HMWV3HUtKRzYEWbScfMCWbwvnnWYtw//YzdRTPsKwVZZcmA
         bCpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797508749; x=1798113549;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dl/1+IHCdhH7buvCurnryHOV+3ZeJGPJnm5Px5yjl2k=;
        b=Iwgt4gw16IkGUBFYTKv4FpwM9+xsuxCAfcP/x8LjQM7+WSyYOvYtvgZUHB4h6g9FIB
         XD7AhxQJ9UGeOc2Ao/OojQxtWM9wGrmOYp9j8ZTi8ILcXCk3g4LW5swuBBof5J1nodmd
         VIiLt1mFUuXBWKe47eieFUwPGZBpeFjhy0LSgxkqRYp7nsTHTacdoEZNcGIgZoL9hFvw
         0jtp4ZMpJJiRk2cPJy4ZX5Y3veNMs4jpCuGBzgwvpgSWMYYI4qBFNKRnuAygXDVvSec7
         bARlSdbdjC2O/jNFjxIHnLD7cssDhI7ZSJo+sa2PDbs9qpzVkPoAxLbZMFZ02/3ab90K
         83aA==
X-Forwarded-Encrypted: i=1; AL+hErF/M58pUlkX8EMfY613NSSdvB/XP0Qok6bErh4Tsh1kbjprT0mXcPpp9nJ3g4fB3dGhFn9hAb+l+e0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGFNKw5k5OQ0QvdR3YPFue1Trf4lY6KUCqZ62GBravje7ygNQAl
	ZwTEPgo7vkWQglLoCwPrS/XQOuHgSvU8IXkou4GKIpJjNpUWm3g8SeeOWXxBu/t+
X-Gm-Gg: AZFdTZcKlK0BrQzyIorZ+xCU5CUcLliNpd5PSxdj4eYOc2F37XAvlvSfUHpD8rbOOXC
	v3bQRBsETTLBy1IFFMRUrS6bzFo0j+1Kt0D9sUxDq+wtwXxNXft+1Hu84iJm3/+7LfNoocSu6aM
	676aKDuWC3CR7MZudRGGvIdLze7zLL9Rzf6WdjJfcAprVkq1gwkt5mwEvn9i7bjeyDeISzYoZrU
	kSwFWneaQ+s5zC/jjZSxYKaUdfo3lA6RvATYRyTV+YznMB5k/d+w8oT9qdcvJBxVQTV5sMAE7DX
	APIuI4le1v9yw5cU1UfrKPpmTBx2XhY9FrzsRSt2ie9BUfRARZvgY0kbH+hVDoxmXwuKFToAAM/
	uFNvqv2cw1FJlSVf5ilb6PEgu1GbK/lFSy/BkaHU6RxbG5KSRD+4ABKW14UWQAccV7syYwr1ixR
	8foN2oRn4bB7+07PTVP8OzV4PY1GvtconUE7HGTPwXY2W8iFK2RFP+SikcS/zl6ttpOcf6OeNBT
	MHvgy+hpKszc9DcODKogxB5HvlnolUhzN/Qgi9yjAo7dPmpYlhi7FMU2TAogY7KwWtdn7221Rwi
	UbmxH8gRZvf5oz0HVPCOEKGUsl/4UOW/zBMQs7vHkNEDvLF8/uAD3GiwmBxI60zLnrT90xwzy0k
	XhulFLBOv
X-Received: by 2002:a05:6214:caa:b0:921:d99b:d94a with SMTP id 6a1803df08f44-924534d579dmr28741366d6.44.1797508748877;
        Thu, 17 Dec 2026 03:59:08 -0800 (PST)
Received: from [127.0.0.1] ([135.136.37.44])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924358475bfsm41980526d6.40.2026.12.17.03.59.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 03:59:08 -0800 (PST)
From: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	linux-usb@vger.kernel.org,
	linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH] usb: typec: qcom-pmic-typec: wait for CC debounce in get_cc()
Date: Thu, 17 Dec 2026 16:58:26 +0500
Message-ID: <20261217115826.66035-1-vladislav.poplavskiy2004@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <6f792e6a-aeec-4c08-9ec6-9849d2a3cb7e@oss.qualcomm.com>
References: <20261217064531.71725-1-vladislav.poplavskiy2004@gmail.com> <6f792e6a-aeec-4c08-9ec6-9849d2a3cb7e@oss.qualcomm.com>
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

On 12/17/26 11:19 AM, Konrad Dybcio wrote:
> Please check out the sashiko findings:

Thanks, I tried both suggestions on the Xiaomi Pad 6.

With or-rid-detect-change enabled, I got an interrupt every 35 ms
with nothing plugged in. Masking TYPEC_STATE_MACHINE_CHANGE_INT_EN
stopped that, but TCPM then got stuck in SNK_DEBOUNCED on both
attempts with an unpowered hub.

When or-rid fired, DEBOUNCE_DONE was set but SNK_STATUS was zero.
The driver reported default Rp. About 130 ms later cc-state-change
fired and the PMIC reported Rd. I've left the IRQs alone in v2.

On all four unplugs from SRC_READY, CC_ATTACHED was still set and
DEBOUNCE_DONE was clear. Returning -EBUSY there could leave VBUS on.
I checked TYPEC_STATE_MACHINE_STATUS instead. It read 0x01 each
time, so get_cc() reported both pins open and TCPM detached.

The hub worked at boot and on three replugs in both orientations.
After a Hard Reset on resume, VBUS came back in 0.85 s and the
tablet negotiated 9 V at 2 A. None of these tests hit the new
-EBUSY path where the state machine still reports an attachment.

Vladislav
