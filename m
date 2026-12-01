Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796106120;
	b=4myVXQM8F0UJ5ZAprudP7sXC2lEildqJC16/g5Jwynj2xCIWUnnozPAACTf97yUmq3Es
	 jojETJP2y0NZWRczksx6YINFTyG9GFz4Gxk/9ABaRpZbTZjvKJxe6WzG4vYZAvLwhDCT/
	 GQOwZKeykRuKRvP5y86sMV/bKLAXEcRbHxQT+/aBHb1WsONT0+69aa+gC7Yh1tLWvMwSP
	 B+sZZHL2UVf0FKK5A81ShsajthVjDDpA2SOWXGMQocxzY0eyp1RKMrsE0L5EV4efblRFO
	 UpWROrTpLNQE0SoCOsE9CTG4OpAv9X4au6AApLmWxwifEhlM6GYZgk4qK5+BLmy9SOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796106120;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wr+2tCVmc9xb/Je76QbsIVK9poYVDRByMxY0EaLcr3Y=;
	b=IFk7GErT3aK0T8CBlmqPW04c4OwqZZItA8pIKVxuQROO202dLWdzW5TpXcwiDTA2tcIR
	 tW6AgU+IqCtpzAhnl2+sBxKbf0dRZr1mixs+HPF3zxeI0FlHihohaTWdl2H3fuyKJ9R1e
	 GXGUf/qinI7rXJcHIaX7u/gI+I9TmqSzqjHOTBamOrmk6f+L5FOAyWQhTL30/zHvIsM1F
	 4+nm2F/exxpzrRBa1B7N5u9AI5M9QD6o/Lv/CkWnbjDYNwrnRpvPbU2XRjLClkyZCgs5E
	 Apl8kxDeSOvC1zfZcFGIoMgL90scvTbdilfOZL3vwUECxbG9NOUAOxSYFNGlFRpIsgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vlz4luck;
	arc=none smtp.remote-ip=209.85.222.176
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com [209.85.222.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69B6E606A31A
	for <linux-usb@vger.kernel.org>; Tue,  1 Dec 2026 06:22:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69B6E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vlz4luck
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-93f269e335eso1303421985a.3
        for <linux-usb@vger.kernel.org>; Mon, 30 Nov 2026 22:22:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796106119; x=1796710919; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wr+2tCVmc9xb/Je76QbsIVK9poYVDRByMxY0EaLcr3Y=;
        b=Vlz4luckf9Y69k1Zi/gF2reZlPfzYRFkNbm3adPcGcy0RtSJalMoU1CVbzdnRbnSup
         IDjzqWzhTfSv/iB9WnrKMr39nRxXiwBIDCT12oinIMTMaV70Na073x1r/iYpmhHMI6DY
         4JH4rrbt+bjPJ4bXPxiQl6notigrj615zpKFgA3iWJdv7vzPB9HUM1GFjHRLxIg89tpt
         liwC74W5Mcsdw7U2mdRq3jFujKXDQWic+2jpGtkFOoCb/zUyY+qbt16IDDNV9jCRYeMc
         65v9mpLs7fGVYMHXso6He4K5IPUxXTloUIj9DEMdVYJOqjEhmkOmeXVBIhuLA4WFfTrP
         Uz7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796106119; x=1796710919;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wr+2tCVmc9xb/Je76QbsIVK9poYVDRByMxY0EaLcr3Y=;
        b=I4UsQzIHInkDnGMtDEuNwtetwwV71gcB+ixZU8vo2B6CYWBEk7tl4TN7Yhe3eDs4YM
         CzbZSM8dcPX4RzM7gU18czdwTx440uBHA90PAnK28GseQYW659Xsj9TjAhJggYmjzoS9
         +PBkQQlOLNMvwPBIDyL5ppkSsBz2bCDS+cGsd0SpklnlELGqCgj+zRCTxjz7/DkH+7n5
         GsV5aVqA79ZW/ZWAsXCAeDV37xvEivEcyN48QyCgcIiXHv1gwHsdRRbxKcF90UsC7qKM
         UTBg/oZas7lcrRqpTUFuFQL4Buj38a7esmN0m81JFHNMhwMEJ9Zijfd2zemYAg8qptfm
         bc1A==
X-Forwarded-Encrypted: i=1; AL+hErHxMV7Sjt5u1m5y2qiZTK6Yhmn+bvS4nmtwAwW/Indff8rOzNotT6sQAgSzNolqJRDxEo781Q32oVw=@vger.kernel.org
X-Gm-Message-State: APuU4Z826T1vmfmFLWnNJ/034ziDEP5/4AmDgDDAp1/SzCEK2OIuUKMt
	WUUSs2BomRZS/Iueey7We0HhmJCIAaLfauIHC027vTG7/Zvl7N4acTWh
X-Gm-Gg: AZFdTZco4XUQ+y9+48bjNYJ+sCO3ci1gBO/2dhkr/wsU3sAEuhCDBUhog+l1Ss3gaSm
	/FCnsXAc8dYzsLppeDiIbDJOsYbnqiGsQPNgKrNLsojvclk45/WRncD7odTL2ed3rgUoMPAbFh4
	kQ8dyFqb/FDsEs/EPHUcsiNcDrk4vfZ6XsDP/PGHnMUVTf5PTk4cIxK9mkh90aElCuWT4unhP1V
	QejqZRhdv3VWcCJPib579hUGeknSTuZOQ1+pV09D3lQRmF0OFdCTotmlq2hobILukKfqGMkmaYf
	gDTiPNhcjrBmSnORZsBto2z1kytT2C3vrjFT5+3O7PEIxAyz6+0Yx5CPR0cS4NQ4/ZE9rhYAlh8
	HqsqaJVZllDD2gXcFDQm2X9IilStdjUmXJ19k9WT5AXsFBNXMp0eVu1/ytTjzoOfzdal5jda4vw
	Lhpt/Wtug4R2Fpn0pH8CJsKfHvUBEtqbl0xuY3gksX6lE/+6p8knPXMeXwcdu7JcwfLNWu1V2a8
	7jPcW3j4qUXHOWQ1J+ffquVv+h3WDGg4pAkrEPcY9zB5btpp9MhaUwTu2FgvRqZntr3AtZ54Syz
	Pr1iiscgvKl4eLr5hkibvSliZa027iRjnu41fZPi1fNzVj/DLpLYQAB5wLy/4wY+J+Lnij+bPUg
	xiNHUSSYH1V/hagHbR84qF2GlEQ0r/1XellAoONHPQ2XeGr8=
X-Received: by 2002:a05:620a:1725:b0:93e:f931:a886 with SMTP id af79cd13be357-949bab0ee9bmr6806669985a.57.1796106119323;
        Mon, 30 Nov 2026 22:21:59 -0800 (PST)
Received: from zeppelin-x.sky (dhcp-9-244-177-183.gobrightspeed.net. [9.244.177.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a0189dbcesm1698986085a.13.2026.11.30.22.21.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 22:21:58 -0800 (PST)
From: Felipe Infante de Castro <felipe.infante.de.castro@gmail.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Birk Skyum <birk.skyum@pm.me>,
	Mika Westerberg <westeri@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	linux-usb@vger.kernel.org
Subject: Re: [RFC DNM PATCH 00/15] Qualcomm USB4 host router
Date: Tue,  1 Dec 2026 01:21:55 -0500
Message-ID: <20261201062155.1264654-1-felipe.infante.de.castro@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261124-topic-next-20261116-fsm-mvp-v1-0-a9b45c69cd38@oss.qualcomm.com>
References: <20261124-topic-next-20261116-fsm-mvp-v1-0-a9b45c69cd38@oss.qualcomm.com>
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

On Tue, Nov 24, 2026 at 09:01:29PM +0100, Konrad Dybcio wrote:
> Said state machine is an attempt to tame the delicate clock setup,
> which if we don't get perfectly right results in the machine hard-
> crashing. More on that in the big comment at the top of the driver.

Hi Konrad,

One data point on that from Hamoa, in case it is useful when the driver
gets there.

On a Surface Laptop 7 15" (x1e80100-microsoft-romulus15) the SoC resets
about 50 ms after the host router's USB3 adapter is enabled (2 of 2
runs, either port) unless the router's USB pipe clock has a vote:
GCC_USB4_0_PHY_USB_PIPE_CLK (0x9f0a4) and GCC_USB4_1_PHY_USB_PIPE_CLK
(0x2b0a4). With dwc3-qcom bound and awake their CLK_OFF bit is already
clear while the enable bit is still 0, so the status alone looks fine.
Voting for the clock before the USB3 path is enabled removes the reset
on both ports.

This is on an out-of-tree stack (Jim Martin's Glymur driver extended to
X1E80100), not on your series, so take it as a hardware observation
only. USB3 and PCIe tunnels both run on that stack on this laptop.

[..]
> It requires
> loadable firmware which will be posted to linux-firmware soon.

Will that include the Hamoa router firmware, or Glymur only for now?

I can test on this laptop (two USB4 ports, PS8830 retimers) whenever a
version of the series covers Hamoa, and report back.

One correction to my mail of 29 November [1]: the time I gave there for
dock USB3 bring-up with the host retimer scan skipped (2.45 s to
0.96 s) did not reproduce when I measured again (1.36 s to 1.22 s). The
drop counts in that mail stand.

[1] https://lore.kernel.org/all/179594959805.39844.8246716936546308802@gmail.com/

Thanks,
Felipe
