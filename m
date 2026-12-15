Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797346544;
	b=YkGmbmx7tplhNi3PoY8UWEOnN21drcN/vzpgZp9OCw4aOuk8VnlrkCD7xDiEXVop3/kq
	 IA6bshBG6xUEmBbNfY5K3EzQnKwOZyZaLH8IQj/e8VxwwlRUz3sKbLVHsIquBfb0vRGUp
	 cYyZDep2IDbxqCLwefp9kFC4D2ZPhpdieTzD3OFEbv0dtFrD0D+JAAnPrFzE0K0nINxwQ
	 IZub+CpYkqtq8y9t4wea9ieXATByP1aYq7A1iKqg2KkBYvWACISwIBQLvyt90/PZ4F6pY
	 iZeCjzmownfGFCc6g13lx38JNzWZ0h5AR6IiClkCrZZkbNc9CxQzu1JhRLMD6CaGGzA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797346544;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=uKBuKEVEw7EmA6eFzVJTfXZKXvrbTmZEm4dMoOOzodA=;
	b=c/EG8oSRUlUwIlVK0eSEh0PSmt/q3AKZeYF5IPrIZZ81D6yvUC2kxyR/EZRgh9XI6RAx
	 O7X1LAB2ZRHnK8XHe+T3OSe+7z6UwUwnCyNA39nT2kvkqe0gQPKidX8aiVjCziedqI44p
	 8YOkBy6zabqkifp0+lT/OgP1ObfdfrCNHR6JVFLXb6h/NozoihDSfmEY8EUBobBTt3cR2
	 hZcn+zq4kJlihpnSJbCB3udrpOX/X7lEIzroFfYq7gfojrskEb6NQmr2bFBkXodjw8q+z
	 4rn1BE+h6qJmQtLbNfSsgyeNSvFmZlwFkw/lhV/SQdXnc6Tml2ZBlfXefcoxrz+zsgw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mechasystems.com;
	spf=pass smtp.mailfrom=mechasystems.com;
	dkim=pass header.d=mechasystems.com header.i=@mechasystems.com header.a=rsa-sha256 header.s=google header.b=EO2qxLXN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CAC2606A6A1
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 14:55:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CAC2606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mechasystems.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mechasystems.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mechasystems.com header.i=@mechasystems.com header.a=rsa-sha256 header.s=google header.b=EO2qxLXN
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b5d5f9938cso855831c88.1
        for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 06:55:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797346538; cv=none;
        d=google.com; s=arc-20260327;
        b=j3/XYuM1PL5T8OpnN6E6pdB8dNw5hSIv6Q+flLeYE65mUJYqbJyc3QlNe+eDpdYPKl
         8xFIh5uWRrYZV2KhKVS/YUrBPXpSrqmCpMx69tX73g8jxJEZN/pTl/pR1rO9/9N5X43I
         MOzggXegvU4HuxScl4lSwKXXuLJXksBPdJAYxQaUN2adsPNNFrkQLXBUZHBP+xV9GEH9
         qJq3SbxlSyTVBry1ce7OrwxoPv4RHjg6wwBN1vYPfETjfW1zHLf5sJcdefmun9zFdsy7
         xCOHtRkUlaLPhtwzr6XF8qaM5dWmhAnzBw5FTFRLzHj7VqJOdlI9DXSgyxQTkeaE+4jo
         +Zzg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=uKBuKEVEw7EmA6eFzVJTfXZKXvrbTmZEm4dMoOOzodA=;
        fh=1YGn2l4W5tytBhcG+/iM203bupkrXQJDg9QRwLE19aY=;
        b=iu8AfhIu0ir25iC2zQIP1IUTjJM0dLKxPy8q67z2vMGTpldwJKKL/ngxdlO2KLbzWd
         8Qr1KPTUZcJ+VBdvNnAoU4b6zrxeU2plGNbOmnshBsOCuerSe+sk67e8UrvObVvpqAIL
         s3jH059o0f1fcWR2zhMXz++MIQtOAK9uc3f2jLF+i247E42UFVBzRnSmscngwzSMY1IV
         9wuQaqY5qN2H2tbiIH7Ks6Gt6eNDq4rzk37RDcoj7ZjwuyL/MUjgNQ7kvmUwwgVabHwJ
         EWGRbvPYPxrC8s9URlzuv8AlRnELgpSeQHxsdwJzDYdz7nT7+sPJk6TdC6jVwbax5315
         PZeA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mechasystems.com; s=google; t=1797346538; x=1797951338; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uKBuKEVEw7EmA6eFzVJTfXZKXvrbTmZEm4dMoOOzodA=;
        b=EO2qxLXNu0ZHedDnHGZGrp2sK5k8dN1zpZxBMvo8FDIqLTL52jJ/B9pdmFsrsuAD1o
         26WuaJIhRb85l3iYbeK/qIBce+8HEgrJXNch/Lk9+Icxxz778VWX5DrJmPukg3z3vGQZ
         VDSiG0m3kMtPP7NcfcuVv7iBayz7BmKKpT15UYkMZ5qZHhGpTm4WHX++yZ/ILE4JunJH
         +HXoWcyeo1Q9dKVyg9a6WwXOli9yyQ5icCzV8+g0ispY3u+TubQVFp+w3UzINXU3+z46
         k2Zxoq8vvGFP8tkN64QAODxchGpHtCIt51AJw9NkJgwz+f8oF6JpZc3zapgiSspkS4cD
         LDHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797346538; x=1797951338;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=uKBuKEVEw7EmA6eFzVJTfXZKXvrbTmZEm4dMoOOzodA=;
        b=J4+gJsan2bXGZT6QJWNkXNVcgDo+Agugi7xoMvCu7BtM6J3iBpYcGhnXXqnzlIpafo
         9NECk6S3uIOFam61Ii9hrkGqH6zEpn4rqt/hAt9vfvvG/5R8EUZyKYXtb54Y1m7iajDs
         7UMTUH+/8rtc4NCClUjaWqwqX49zugemJrfSKZWews5PBBIS6d9Azf2wB2WT5bTo3PO5
         kk1rlNxg64iquwPHu+2R++YMGf8kwXQ/UrV4Mx4YWl81jphR4+y68ZiNNXjUlU/aMUwA
         xS+KhYWEDK7W7w1Dx9+2gjee1nnCBiG2XcOsUquBRFK1TRkTtPP4hOU3SJyTDJs7KDWx
         HrQQ==
X-Gm-Message-State: AB4q+uG95sLcWYMldVFQvbxi/+1H+hzFm/mjifA+n8TkVtnWzz6I1sew
	fufpkFVr1CDktUraZoE+GIEXcl4KDnKSt724wE2ajLFguF0EdFdbceUGY3GXXJWAzTRjMZXrygj
	S6FDavpS8d9FZuIXxWcre6HuCpBeZT2PM/hstXPTe3XElZCj9/T8Bpqg=
X-Gm-Gg: AZFdTZfPADU55jdMwU7UX/eTDEUCnGUhsayVIaFoS9AqapyGb4uQqmexvLnQvjDUkCW
	lpVb2bVfOkPD8JVrhG516ZhDW0YJKUASmMM9how7B3vtlZrQjXLpCuUz8QUFfRkM7Ws6UJrCLg4
	KoIOux48dmAU0fEnRd0jxeE4D42X8ig+vLAoJ66yu2o/x1IMV+MVvl9i1MIBthEj6uU2F27Wnz7
	eASEMm5tk5E3kUlpXIFbTWT/h0Jqh8KzXqD5oE6qfBuScnTcLKlt7bl3wgldxfj8MCGD3jLVN/a
	YHnrpPMSCLemGZj/rSaXGWMaLI3kL19flHGCaFCxZvx2D5rxPfPnU0GcYTbK2Dstzn5aXXl6GqL
	m1EU5/MiNtMSxuII1LXZxDZcMsSYqHr76tPnW2pNLuaG0/6W34+gFmnrJKPl3zy8edCoapyP5be
	o5q0k=
X-Received: by 2002:a05:701a:cbd2:10b0:1b7:7922:68b8 with SMTP id
 a92af1059eb24-1b783b10614mr1935027c88.5.1797346538277; Tue, 15 Dec 2026
 06:55:38 -0800 (PST)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Advait Dhamorikar <advaitd@mechasystems.com>
Date: Tue, 15 Dec 2026 20:25:27 +0530
X-Gm-Features: Aa3M54oL0as73XoxVugcYbrBzq7RUzSORc-K7BED7Jiqp9sJfaXCj4PpRyJGxKA
Message-ID: <CAAPs2HRD0tdyT8sz2phFUQhkSPQ_nx7+GSA=OimAqV4kxcyoeg@mail.gmail.com>
Subject: usb: dwc3: imx8mp: avoiding xHCI reinit on resume without USB wakeup
To: linux-usb@vger.kernel.org, linux-pm@vger.kernel.org, imx@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Cc: Thinh Nguyen <Thinh.Nguyen@synopsys.com>, Ulf Hansson <ulfh@kernel.org>, 
	Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Xu Yang <xu.yang_2@nxp.com>
Content-Type: text/plain; charset="UTF-8"

Hi all,

On i.MX8MP (Mecha Comet, dwc3-imx8mp in host mode with an onboard
GL3523 hub), USB is not configured as a wakeup source (explained later).
So, the glue's power/wakeup is disabled, and the dwc3 core child is never made
wakeup capable, dwc3_suspend_common() always takes the dwc3_core_exit()
path in system suspend, and genpd then powers off the HSIO USB domain.
Every resume ends with "xHC error in resume, USBSTS 0x411, Reinit", "root hub
lost power", and port resets on both halves of the hub, costing about
~2 s on device resume due to the reinit. I am trying to bring total resume time
down and this seems to be the largest cost.

Making USB a wakeup source doesn't seem to be an option: with wakeup
enabled on the glue, dwc3-imx8mp arms USB_WAKEUP_DPDM_EN and the
wakeup IRQ, and the system wakes up immediately after entering suspend.
I don't need USB wakeup, only for the controller to keep its state.

To avoid the reinit, I kept the controller and PHYs powered:
- set GENPD_FLAG_ACTIVE_WAKEUP on the HSIO USB domain in
  imx8mp-blk-ctrl (the USB PHY domains already have it);
- in dwc3-imx8mp, behind a `keep-power-in-suspend` DT property, enabled
  wakeup on the dwc3 core child only (so the core is kept instead of
  dwc3_core_exit(), with no wakeup armed on the glue), kept the
  suspend clock on, and set the awake path on the glue and PHY providers.

With this, xHCI resumes with its state intact, the USB2 side of the
hub no longer resets, and device resume drops to ~0.5 s. The
SuperSpeed side still resets, which I am investigating. Suspend
current goes from 0.029 A to 0.036 A.

How should I upstream this cleanly?
- Would dwc3 accept keeping the core powered when USB is not a wakeup
  source?
- Is a DT property acceptable for this, or should it be runtime policy?

Happy to send a series once I have some clarity.

Best regards,
Advait
