Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797355121;
	b=rgg9yXc668KWRz8D6nyrVU61w3bqAZF8gXiskwUt49MSwRcstCmYWLtaS27wgqREyrex
	 ypgHszTRXHUnJaret6Gt7EV35cjUvfXlBWokC9S7PwprIHeIE30gFGBL2tkguvzJTm40l
	 yptkXbKdiOzVO6VjpwN7jrupK2topHkeufPMs8DP+hQ2RaIEFL0Qs1czlj6j3uQEJ+sqh
	 vq24bwHig3O+kAa/V2VP+ivFYzQ2DE2Nv4gX7HuyVBmTL0DJfU4wvUixab+HirLkBC/ay
	 BWz+tBzByQ2GoOTOyHLWQH48EfNNR6uCxf8uo57fGJTrP4Q70Fl0ke494MFM8K5tFdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797355121;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wiltq1lYGwtnV7bK8xwEVl6FjJSaihdc61eZiyLfx80=;
	b=HTdFrQeCP3BbJhwUqh5lo7oQJrBkEzPp4A4sv7EX/m9d7p8rvVylWtKm6vejwe/05byD
	 2w8R4Al4HgiSiihzYTP5b4XAJWJYtY+h4jsYZMz/Ih629L3DUAavKMAzjzBV8ezWXcTvp
	 UfENExE2AwuwIg8FoeVD6de/exL+VSyagqzariZxsMxjx2C7/N9NpYULGQR0SSxNcDKEO
	 kihn1M3m9PfImXNZXHMysK5Cyl2BOBFiYo1wFiPAWsqsFHe8Q6GC9RSoKw8Fo6z2ZcrYh
	 ehaE/i7gr/pD55y2kt/xt1TwkPVRxPIdecIaNtdNgndFxCkz3AcN//mT+H9CuWougwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YR0CIRLy;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 386DD606A31F
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 17:18:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 386DD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YR0CIRLy
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b8eab3b6b5so875186a91.0
        for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 09:18:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797355121; x=1797959921; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wiltq1lYGwtnV7bK8xwEVl6FjJSaihdc61eZiyLfx80=;
        b=YR0CIRLyEWQpSnIRcho3Om63GxaCcsCDJUpmOtLr2pC0ku1EnccydJkO+5/YXSOTRk
         iZRaRgGJLqkhqIaJ2NcH37Flp7Tb4JNBMkawsn10KLM5kHdgHWk8CrU4i/ZNiRvhJfGE
         3k1bz1jIcxssm0YOr73RqG1Du1nXsCtkAtrcD3symD1G3iLBDRNKsJCnrTsuBz2yswan
         uRbGXQbvESy5mQlmS0QdpHWWFG2U64wNt9muCC9jMn9H42MWTDfiiuDOxrOb45R6uNVQ
         fkhtnv5isilzzxzX1Ndrvm2nRB+k/XZWbOpSg2W/jYQDn67TrGSXwjYKKGWCq0KDA6Fy
         Qw4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797355121; x=1797959921;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wiltq1lYGwtnV7bK8xwEVl6FjJSaihdc61eZiyLfx80=;
        b=C7Uj97AmJbbmJD07kuMBvhHYZNhcpDQwDohbSKjWbkdg/A9CGqHbjEYP5YBqBNzrNz
         HG0IMAjCQG/xiQqs746UoqvK6Jo9kRH98W7XmgiLrHS2Per1mndbvaXFZw7wQ/fKEkpS
         cX33Qcyb5KvLDK3aOPiXZyrWcKFP+IsX6z3RBwZ4efZMJKGhrTlW4RvnTNtRHGRABxpx
         tp/DT+GoxP4imrVU849Y4H2FxQlUF9NqomiVaFo/VMS44eq+IRFdDdkmn1gSttUwj569
         pFYWrL3GG/ZFSSTva9t9fqdkVuQRPKG7GDTFtT1ZeiJEkTtCfTTg+Sl99TW/P2vVqAxN
         TlQQ==
X-Forwarded-Encrypted: i=1; AL+hErHXjIHSnfsjiJ+hgIiIEeqOun6Fx3mlTfz02Dlt9+x6am5ye8/LXIicOZeCKVYXby5c+CzwtrwWKdQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uENf5IXgabS0mQm6NZZBbJLHeYhNez2jxn5xi2rEOfgeS5emmL0
	81m5hL1ZvcvRCcI6mkg1bNrmjxp7draE9XaDLiEBVfbKLawdo93FPH3v/JwMLjt0
X-Gm-Gg: AZFdTZd19ZQqicGmiZJg6y2woRqSNWs+Wn6v+ajVkIM1HZ6TOM/9zcWbxsYogoo5xaR
	1W/bgO+lSgrIbwvrRZ4A8S0V8TuHE095q0SQ5bCIlkgbVs8zloHUR7naFQdT2aPDgipteLaiKyU
	DsXPCA9Vf4SIt+IjhA1foIt4euF8ApDtZiRJeu+LzsPP3ndvhesHm8OJ3WPG/zPhe4WTP1Vwg64
	KFolfIv2GP1jYcxlec/G+hdvzxcMxaVrfgWuowsGu6aIBA2bpN9b/0St/zyl1wfyNpW004kh2R+
	VDs38XldHNZzx030644H2qBiywO1MUkNUamxogn5e/rRNjJ6xx7vz+W2XmgVdHbNbLjkXJZOsPL
	gVrcAB3rsig5XKDapMKuVhM7XHQZn+5fPCIiKbj5GXadix57elKe5KqqHdRkQ4F8vExhQxilsFu
	HD6eABOk5ZWHgU2WSn7xFzlRo9tAFHcsl5dEeWjLJYnLWIgoHCj6QQ8piExqYuFP2RM15iPRon2
	sq8UcUQjDaSBkn6bS39m4cO0iCOGGOJrV9bPpLxfg2KuLuj3sA7a0LaZtVID6Lms38mWOFwRmBE
	BOXjylQsIpAshn5Olt2j4Ep7LZB3ku0G0mAzZlxhDMk4x9hbNOb0Aw==
X-Received: by 2002:a17:90b:4a43:b0:3a8:185:cf40 with SMTP id 98e67ed59e1d1-3b94606d21dmr143260a91.10.1797355120597;
        Tue, 15 Dec 2026 09:18:40 -0800 (PST)
Received: from localhost.localdomain ([2406:b400:f14:146e:b779:4831:3712:872e])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b945e318c3sm146928a91.1.2026.12.15.09.18.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 09:18:40 -0800 (PST)
From: Mahendra Reddy Cheemalamarri <mahendrareddy0435@gmail.com>
To: greg@kroah.com
Cc: Thinh.Nguyen@synopsys.com,
	linux-arm-msm@vger.kernel.org,
	linux-usb@vger.kernel.org,
	mahendrareddy0435@gmail.com
Subject: Re: [PATCH] usb: dwc3: Move USB2 speed lookup to host layer
Date: Tue, 15 Dec 2026 22:48:20 +0530
Message-ID: <20261215171820.278808-1-mahendrareddy0435@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <2026121534-aerosol-diffusive-a382@gregkh>
References: <2026121534-aerosol-diffusive-a382@gregkh>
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

Hi Greg,

> But why? What needs this?

The Qualcomm glue reads the USB2 port speed during host-mode suspend to
select the DP/DM PHY wake interrupts. Low-speed devices use the DM line;
full- and high-speed devices use the DP line. When no device is connected,
both lines are configured to detect a new connection.

> And didn't checkpatch complain about this line?
>
> How was this found and tested?

I ran scripts/checkpatch.pl on the patch; it reported no warnings or
errors. I found the code while following the FIXME in the Qualcomm glue
driver. I also ran git diff --check and built the DWC3 directory and both
Qualcomm driver objects. I did not test this on hardware.

The review is correct that my patch only moves the HCD/root-hub lookup
into host.c; it still accesses xHCI internals. It also doesn't add the
required locking, lifetime guarantees, or documentation for the exported
helper's preconditions. I should not have described this as fixing the
layering violation.

Please consider this version dropped. I'll rework the design to address
the layering and synchronization issues before sending a revised patch.

Thanks,
Mahendra Reddy
