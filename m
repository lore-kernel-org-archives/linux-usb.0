Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797409976;
	b=Zb3bojj9Mv9dtCkyOkNaBjsSoQ9QLIUXAd7IW8y+7pAXXffcqgZOhwc8lNash2XpxMcI
	 voTazovPBtWcyBxEkxTaTa5W40XQDWccxkeYi+OG9DO7rSQuXdoH9UXtgCamx/HmKAktW
	 1h+TANUpap7y/uO6p1k/JX7sD+RRPrjoZ5SgtdGGJ00ODr9dbLPqXa5N9AFvZgtcwOMhC
	 dS8/OKLnTO3zlaakezdHFH5DZiuEPIIB2X/loolUJW3D25YIyqHD1+veL70IF39X2jHHf
	 ppY1iyhJecEn/kPJYsqPam2X2cprHddZRuTeNzx6z4B6ksE+AD921t3i0r/3CSve/Fw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797409976;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=Y4YFscqmvdjOYspIbT45eatAVBXEbOavO37rHsKDKf0=;
	b=GtifMnpgSaJvfrfrdEXkVFNt9OMnq7H0W3Cej7m9jEK0R5bcTJRHGXV8VXuHcgXhWIoa
	 zY5Wdnn5QfXKNMb/xsJkmk1V+BBqk7eTsvJFokzoNkia3tjOqqAYZ1DnefOwCLNsoZFLc
	 iKtJ8qYDhbIE/Ok4+rO/Qgejk2pLUQW8m+lYpVY0CGC9fovh6K057iR6raxvvRDu3cryI
	 Jjx0aGqfyZGaJ2c/FtwPmIa8M/iqqkUEnCYHR39VjK1InZDRZVhn2+vsL5liQU9rs7gts
	 rOlC/4rPeJP1E+gjJytgib4ie/KjxDdwWZVDdCX3wFzwH5Au/rHM0QPLK2Y+vQ3sAIA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mechasystems.com;
	spf=pass smtp.mailfrom=mechasystems.com;
	dkim=pass header.d=mechasystems.com header.i=@mechasystems.com header.a=rsa-sha256 header.s=google header.b=R9DgdiFO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F44C606A324
	for <linux-usb@vger.kernel.org>; Wed, 16 Dec 2026 08:32:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F44C606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mechasystems.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mechasystems.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mechasystems.com header.i=@mechasystems.com header.a=rsa-sha256 header.s=google header.b=R9DgdiFO
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so2384415c88.1
        for <linux-usb@vger.kernel.org>; Wed, 16 Dec 2026 00:32:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797409975; cv=none;
        d=google.com; s=arc-20260327;
        b=k/psFNFQkCbsGrgKQXUbBu5OsxunnchVd3QcYEcOOgZqllwSswnv+gp0iG078z4XD3
         RvZ/hsP4xkuGqRyrlNC3zZEmoLXFnjtB4AeWUKYdCbc/5OkXCbIKdQByrk4NZXr9Y9SK
         214tskur0XcSCxuuEX4YubQPgvoMkLCgIl9ht4D9zZZ/ByMUD0/UA1bYXAvkn92wXR7b
         xChX2IquOgyYOSt0IoEOSCxaVzhLd8UNcUXT907czAO+WoyIIOzga6OdnOxc/tQnp3LX
         58XfZgP5M2oQXa0rbp8of8V9Lbj6eutDTp2Yab5UaVsIAG+shOO28APF7UeBnGmcDUMh
         ACGg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Y4YFscqmvdjOYspIbT45eatAVBXEbOavO37rHsKDKf0=;
        fh=ihSxhddkEJCbGQjrTitu4JWXr49TvRzMoRNlJcaL/1k=;
        b=WzqDDkLXDZ6j6FoHxvycL1U1hViFw8Ex57Mx5TnwN0zyVK/u58yfp7VjHZRvHWObuV
         tKV8xv630ChByyFxQ4je/DjkHJKP9Yb1U+RFK1k9IodulbWD3+ZsFzb8mXG93CLDRtRJ
         7aIKcMhwYfDV+lKRXHg0aTo/g9r+0vP3vfrpZqgCL17iDIEY5EOXqHSdmc78eSp3fKTk
         DzlMd7tRADARGybDfbji5ujIEupV7lFrIOgJQ23zjm86nFiiVcCJfl79PaZ5yWLUDLeZ
         9wmQxpN/CU6PKksWKuZB7YfQhrTsbnDN9nDO0KpvcgDJiDA4JjkH/iXaqMAXEZXOz7UR
         o+Ig==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mechasystems.com; s=google; t=1797409975; x=1798014775; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y4YFscqmvdjOYspIbT45eatAVBXEbOavO37rHsKDKf0=;
        b=R9DgdiFOgMaa1V7xq5ArRFMWRE046AZlTzBWIarUTIR7tKJLb7hps9ITckkpD3g5oY
         aor9ayd94yo2/pHQ5d486drA6594UuW+EiABxVZABK8WWcSEK87mla5ulCJwtvcbM+2M
         mD8VVbivaw4sc7NxAv2u5oe+oJbGSJ+rezfeIqfmzHQ1Cv7kSC7pRV4VT2zCrdYARrYt
         4F70/XbCzhseGoPAMRbObw3Tf5PhEXsi89ym6iaDvRuNq8WutYVoiCAtY51NT64oc9Qn
         6N0RbYegaVEFpMoyUM/hppYv6zv2K3nZs5DKMgqo3EhP4/1itQ2DGSpeUG/Gvq1VxZ0p
         6SJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797409975; x=1798014775;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Y4YFscqmvdjOYspIbT45eatAVBXEbOavO37rHsKDKf0=;
        b=a1kb7Syt2XLGDfetgSzLEkbhA1kUqCuQVbC/S2LnNdPAKr3XegEk3bBKixg+1Psn+4
         ve1E9NSSwGebI1IwovR4RqIR+dK7C9rEfOEtIsHphA2oEYqk1ThS31c/rXCawZFUkWca
         Xz4aL7g7PEQa45g9y0JDpOQGqCa9j7L1DNDTez9cNG2JhxLsCiQEFYvk4MM7fOfs0qeB
         YWxXqJJrnwqAmRzr6K8c+gfF4qzXLdLqkV6upKpWVZw3FAST5mKQRMczGECdPPJ7cXIC
         m05IBofaf3+ZgnYJfVZkhIFJt9sbsgnaJYyNtXC4ViE0p4rJAu0BFHIYsVKTQ0CrDNMq
         1cbw==
X-Gm-Message-State: AB4q+uGLE4IvTrF1obKOxXsqkmBg6blBR8Hmci3oTDeIb+Z77a1xYebD
	O+O2wDGDULxTXcQCDIQ7B1EO3p3M6F9NeeUVh+YNLi9OhjZOESIdIaI/uCrWNexas7K/M2AmJC6
	FJ0lnsShFL7vrXgsagqJbwdH5aUSwQ4DBTwcoyxdUAQ==
X-Gm-Gg: AZFdTZd7fM/59Qk27ZCIuKGYDCDmBnUsN1A0htDO71hgIZxcYABXrRGYxslOvEm8un1
	8x/QgckfpEzKDI4DizOIvUPjW8up4f1RsGp1BrhDfdRc/6mqSvgOrZrv2BRsNAysJjWiM+GoqJk
	5tZB+OOA1GaO19pVNJ2bqm/AkeJMWqvJap1c4jiT+JoAn/09blq+ddAwYlq6s9V9ou5iEMyU6Mh
	NbeTeq9Zh7KRVq9ycEDzbcTDMboaST6+/aeLJiknPqh3NJ0X4b6VusBHJN1eJ75ceXthYrZm+EZ
	66kotQQ0DN4BNUubgb/dOKsnmYYITwF9c7bShd4kDm5bVD8WsXfRHQ4i4t8X8LN1OsviXxYvNBv
	VlZNMA3qbOnQCvPzTsnuSTlwnBG2oh3H5bcDo1OJS3VGJDyhi8Q1bVnM2rg==
X-Received: by 2002:a05:701a:cc19:10b0:1b5:e38d:302b with SMTP id
 a92af1059eb24-1b8edfeb2e8mr1414923c88.27.1797409974557; Wed, 16 Dec 2026
 00:32:54 -0800 (PST)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAAPs2HRD0tdyT8sz2phFUQhkSPQ_nx7+GSA=OimAqV4kxcyoeg@mail.gmail.com>
 <clr2geghoxwnvf3gwzmrhipfoyeaeivkxlzjbmp54v3i3mugpu@cxxack5ijdin>
In-Reply-To: <clr2geghoxwnvf3gwzmrhipfoyeaeivkxlzjbmp54v3i3mugpu@cxxack5ijdin>
From: Advait Dhamorikar <advaitd@mechasystems.com>
Date: Wed, 16 Dec 2026 14:02:43 +0530
X-Gm-Features: Aa3M54oQ2iR1a0ka0_3ZSmX3XWOGYJmlJHH0LWkL271-3njKnsS8nJzTLo3BLqc
Message-ID: <CAAPs2HT39TyaLJZ=iYCc8V8Zz0dabao0VejdhdyPBmj22hBJ9w@mail.gmail.com>
Subject: Re: usb: dwc3: imx8mp: avoiding xHCI reinit on resume without USB wakeup
To: Xu Yang <xu.yang_2@oss.nxp.com>
Cc: linux-usb@vger.kernel.org, linux-pm@vger.kernel.org, imx@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Thinh Nguyen <Thinh.Nguyen@synopsys.com>, 
	Ulf Hansson <ulfh@kernel.org>, Frank Li <Frank.Li@nxp.com>, 
	Sascha Hauer <s.hauer@pengutronix.de>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Xu Yang <xu.yang_2@nxp.com>, jun.li@nxp.com
Content-Type: text/plain; charset="UTF-8"

Hi Xu,

> Could you explain why the resume time matters for you? Just want to understand
> more usecases.

The device Mecha Comet is a consumer device, so ideally we want near
instant wake from
deep sleep (think mobile phones), the USB reinit holds back the wakeup
sequence and causes
significant delay.

I timed some runs and you can observe the delay (in milli-seconds)
run  thaw_ms  xhci_ms  usb1_ms  usb2_ms  hub1-1_ms  hub2-1_ms  ss_fail
1       3226           0.7      136.6         204.9         450.0
   2864.2            1
2       3224           0.8      137.0         205.0         451.0
   2867.0            1
3       3225           0.8      137.1         204.6         452.2
   2865.0            1

```
[   80.208663] xhci-hcd xhci-hcd.1.auto: xHC error in resume, USBSTS
0x401, Reinit
[   80.208680] usb usb1: root hub lost power or was reset
[   80.208684] usb usb2: root hub lost power or was reset
[   80.483189] usb 1-1: reset high-speed USB device number 2 using xhci-hcd
[   83.015586] usb 2-1: reset SuperSpeed USB device number 2 using xhci-hcd
[   83.134731] usb 2-1: reset SuperSpeed USB device number 2 using xhci-hcd
[   83.406141] OOM killer enabled.
[   83.406148] Restarting tasks: Starting
[   83.407259] Restarting tasks: Done
[   83.407336] random: crng reseeded on system resumption
[   83.407520] usb 2-1: USB disconnect, device number 2
[   83.407774] nxpwifi_sdio mmc0:0001:1: bgscan already stopped!
[   83.435375] PM: suspend exit
```

> I'm afraid it's not acceptable, especially for power-sensitive user.

I understand your concern, that's why I propose setting it as an
optional `keep-power-in-suspend`
flag, similar to how mmc subsystem handles it. If the flag is set in
the dt, the user can bypass
suspend for dwc3 core and PHY, otherwise things work normally as they
are currently.

You can have a look at my commit based on 7.3 here:
https://github.com/mecha-org/linux/commit/a59c1f748b1c4d0fc23931129eaffdbc45671b49

> I just post a patchset for SS port resume time issue:
> https://lore.kernel.org/linux-usb/20261215111009.3748103-1-xu.yang_2@oss.nxp.com/T/#m4f60a6e2c8c002bd2ccb5440c5678b61f011e698
>
> Can you try if it works for you?

Yes, it fixes the SuperSpeed problem here. With your v2 series on top
of usb-testing, the SuperSpeed port is reset once right after the USB2
one and it never disconnects:

```
[  252.719582] usb usb1: root hub lost power or was reset
[  252.719595] usb usb2: root hub lost power or was reset
[  252.998286] usb 1-1: reset high-speed USB device number 3 using xhci-hcd
[  253.258639] usb 2-1: reset SuperSpeed USB device number 3 using xhci-hcd
```
So kernel resume goes from ~3.2 s to ~0.8 s on my board. I'll reply
with a Tested-by on the series thread.

Best regards,
Advait
