Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798751762;
	b=3L4sjr6XDL14HAgNAmQEiExuBZBHR7HHtwdPm2e8PelwzE4IIhFBcp2nlhT/FAQwiIaE
	 9jcXK2ZgjVWzgt1H/mDu2DVTa3LgAWJ8DJEJ5Ccd7TfG1BijStn9liIrOn4YiKY5tZ0Qs
	 BU3kkPAIMMzqp+x4cs68N9Mj04o5YRNPX0A0g1lt6Xo7CGCzO6LQJo7LoREz5xE7eVGTH
	 LhKDNZIM27sJHLlBeBb0ItBvt/pibu2nQJIlNaaY+f8/Iz5A/M0tAjJkurZSMwHm+21Vs
	 1powUHI4zoqPd2p4MLMnIvSAm38Rxow/jKpyvEogSQTe6sPmHMsZlgAhvIxoiii+9rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798751762;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=AgIK8pr+gBRoR200AqLp+fN2o2HrZRYWuUR6vIMxPxM=;
	b=Nk+LptpxpSTWM9X2PuZLVMfiX07oQYUBn/xtfG8BV00TDq9sj4Z7ULeHullkOYO89ju0
	 xd/6G98dOlCKle9LjTNwK9n2fUX+PJ3nmtZ1OSNoJoPZ6qF2oNufzG8kRoeNkZKMWNBBm
	 Mql2N6jq861KfFrbd7IkGw2EOIky/8RtaGLn0FLI1SeGP/qUEqnJcyG9v+NfNzS1wddhk
	 48JMFN0blP5Lle6rAGMOi/jMlr5dM/UzSCPEHCdAzBSfPmmUB/Dc6zbAdF3liUlo2sYEN
	 yUH5wiHx8c2fgx0BdIW5H6phkLikrl/8YtoasLBCEiHfQn0Y5iXd6svZyPwvgtINSow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EshUT3Bd;
	arc=none smtp.remote-ip=209.85.222.197
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC823606A31F
	for <linux-usb@vger.kernel.org>; Thu, 31 Dec 2026 21:16:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC823606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EshUT3Bd
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9524f0b3854so117267185a.1
        for <linux-usb@vger.kernel.org>; Thu, 31 Dec 2026 13:16:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798751761; x=1799356561; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AgIK8pr+gBRoR200AqLp+fN2o2HrZRYWuUR6vIMxPxM=;
        b=EshUT3BdzLKtrqqEvwbLAZVnsENb297M69KONeg/VXdSpmYTUlU334678aAbA50OlU
         /6xlHC++MDPff2M1wfW0Qxr+TDnJNN1g4H2fz4u/e+7MAmSZseolzTfJmMK6cM5aptsC
         l2243j4ziA1sU2kkxHoAgKjDUl/KOMiAE39ogd2k0vqnP9ac81zQGc5MeQP6y14m7Sfj
         BcF2E/kcznRDLsWDrYED/PXYAt9suDaea4X6ljEWvaOGg24XryRAoe77icHxjKwMHJen
         lPlOZrhqHU3YkniC21byCWhz/K3IK85iaAinhTMbsJQI6BOl/QkMV1uh8TXhDyav3rhA
         iTKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798751761; x=1799356561;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AgIK8pr+gBRoR200AqLp+fN2o2HrZRYWuUR6vIMxPxM=;
        b=VzahlUEKmZ3OXuRuMo1861wrjZ4t9wH/O7LNfLfA6fjYeXuAJyueQ+j1meHE0KAgfn
         o+7FafQP60y6wTseWECONInazi0nhHniUhW8o2fusnQm3sgkz6jI0lvf0gvXAOl3InWX
         CDNp9yylGF/d0A1OR4VXRhoL7c36s69dwqISAFoIgNnJ3A4D+rzM4lZM95dvVCaAu6AK
         RFvtVs+ArMNnEnZP1t3rRD2+ugBi1bOi7nTm6rXu+YCrU63wd8soLig9+ZHm+9iqj1ON
         dLR6EdPEoVeHjqjA7kYDbtqXvpOGgLGlzUKNkH4zkv/lE/FneDhaqWpRA2Me4ysjjhlk
         eQIw==
X-Forwarded-Encrypted: i=1; AL+hErGSBtmhFPOQcbDtD0KGIOrSJ9U527t4emzRd0tu7o/XlHhskxaAr1cMvJRnJ0FzfbzevRig9cK3XeI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEhn2sEeBIWHJlAYFkezUlr2l0/t87uf7PZNuC3qcSOF0HQuuXt
	0pWyrZlKTpv57zFMoHIfZz+2V1OiFXA1LQheBuMSHXlCtt2oSPbKDhzSjxrPhrdkgSdqurgO5C9
	jC3S/Hf74KQ==
X-Received: from qkpm19.prod.google.com ([2002:a05:620a:2913:b0:94a:d393:3d21])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:3c17:b0:94c:9f1a:ccbf
 with SMTP id af79cd13be357-9562ad9106emr3808921885a.34.1798751760493; Thu, 31
 Dec 2026 13:16:00 -0800 (PST)
Date: Thu, 31 Dec 2026 16:15:59 -0500
In-Reply-To: <20261224-kbug-l2877-v3-1-6d078ed478bc@illinois.edu>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261224-kbug-l2877-v3-1-6d078ed478bc@illinois.edu>
Message-ID: <willemb.35a525d86a040@google.com>
Subject: Re: [PATCH net v3] r8152: Initialize the read buffer in generic_ocp_read()
From: Willem de Bruijn <willemb@google.com>
To: Weidong Wang via B4 Relay <devnull+weidongw.illinois.edu@kernel.org>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: hayeswang <hayeswang@realtek.com>, linux-usb@vger.kernel.org, 
	netdev@vger.kernel.org, Weidong Wang <weidongw@illinois.edu>
Content-Type: text/plain; charset="utf-8"

Weidong Wang via B4 Relay wrote:
> From: Weidong Wang <weidongw@illinois.edu>
> 
> generic_ocp_read() returns without writing the caller's buffer when the
> device is inaccessible, and get_registers() accepts a short transfer.
> Most callers ignore the result, so stack or heap contents can reach user
> space, for example via ethtool -S.
> 
> Zero the buffer before reading, and fail a short transfer with
> -EREMOTEIO so that it gets the existing 0xff fill.
> 
> Found by a static analysis tool.
> 
> Fixes: ac718b69301c ("net/usb: new driver for RTL8152")
> Signed-off-by: Weidong Wang <weidongw@illinois.edu>
> ---
> Changes in v3:
> - Go back to kmalloc() and fail a short transfer with -EREMOTEIO, so
>   that it gets the 0xff fill (Vadim Fedorenko, Sashiko).
> - v1: https://lore.kernel.org/all/20261214-kbug-l2877-v1-1-8c9b8371f041@illinois.edu/
> - v2: https://lore.kernel.org/all/20261221-kbug-l2877-v2-1-ec21f8d8e4fb@illinois.edu/

Please rebut Sashiko medium and higher findings or address them in a next version.

pw-bot: cr
