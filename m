Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797532471;
	b=ZnDNHhKaPzSXrGeLOjvhoQ12KkZi4U9RjOY8588kKN0B6Y+oPMhx5F2loeyVQVJmxxg+
	 e10LjPb0QYq4C/6SSDexg5QJkEaV49tDIb9thANcrRV3f7vVf7JhS83+rfcTFMYQCDdiu
	 Z5zB8maVpn3p63+/7l87zTvLV0rhIIxBYe3OVzNwkGPUOiMeTrYlnhHxtZ65ONHLU8+VE
	 J0YmVEjcrcVxY1+BWaik70BBpznuExmF64S9MEwRyi1yQb4HDLHpA5Pl5EixRDkpssb31
	 1OkNP2eEAjLq2maL0UhgYoU85Bh53DdGHUGM9MicYp3rXOjtaLN1maDfJrQz3tshxRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797532471;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 From:To:Cc:Subject:In-Reply-To:References;
	bh=XXLmuB7nePx8luXL09/IXmm8ztOYl3HOVoxX/bX6ZgY=;
	b=hFkGeyoNjJa7EC0dUwGkduRoRTV5pPuCQhDNuc6SuAdaHZX5Jz1IpS3jbSS/sbwN/v59
	 WZGh6MN9/X0ZOln2xamAkdjeSncHAvb4RRCzgKWIJ7diQTQp/1DkhGr2gTsJIGSbNVMz2
	 nx6XceI0+cvUx4aTdulglwQSq+B5UPLwuehccgSSGRF9Bh++Nt0eiELPZHc+OV6RBe9Ns
	 sNY3Awoeks4X7FH9/Ro4R2jw/TA3DLfH0a6dj/Z7ffSJba9X07mfGeiNJMRQTqGui5RXz
	 4TIM02rxuxQG4kiKoHdnpgOlCvYeoeBVjtrzIK/Vdok1lPZstHGuyy4YFXDM30Oz7hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="lBhbLeg/";
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8B26606A683
	for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 18:34:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8B26606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lBhbLeg/
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b53db3d0a5so524599a91.0
        for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 10:34:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797532470; x=1798137270; darn=vger.kernel.org;
        h=references:in-reply-to:subject:cc:to:from:content-transfer-encoding
         :content-type:mime-version:message-id:date:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XXLmuB7nePx8luXL09/IXmm8ztOYl3HOVoxX/bX6ZgY=;
        b=lBhbLeg/Cr4AMDgNDfiiL2Y464lU1QRiz3nUFiPrHOVKohtIYfyZrOCBW7pJQFxk7K
         IuzoRi5v9G3PwrlMutXRJCEXTMiUdkHZC/5En3a56XNahXqeYPJl8OX+2R/hFvh0G6cw
         sbx+EirQ54p039CPRlz2Uo8yaQoQ2FAoHZlL1EFb5dts3dVs4VxuqED4T0e4hEA9SgVR
         0/GBZw4B/26aUzAtAwCPrMHSTJon7llrWY+RlM1MIl3tv7cJBeIx81smQCP5meLKP9aY
         fP0YlVh+GntSL4hCFlMn7qSZs/5rU6RonCAHn5bc6I/3px+2PGRVq3mNXfgelaNNTYi2
         b7cQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797532470; x=1798137270;
        h=references:in-reply-to:subject:cc:to:from:content-transfer-encoding
         :content-type:mime-version:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XXLmuB7nePx8luXL09/IXmm8ztOYl3HOVoxX/bX6ZgY=;
        b=ioT+V+7D3A7SE3XO/+eKdg8CC5aBdRdcPZOjv/K6F9cyLUVzjpwFAiysk16bfd5dtE
         R7Dm0kQVCPQu3LYed84SZq4u9Aq33aPNMnVxmJ8yUjZpRzAsK94RDRKUCLm2TS4Gm1dG
         T0iG65Uy5+1KNoFJj7+dh+mC7QxGSK6n4jmnSrVsIbVGqdn0oYxG4n1ACltdplxLHRB3
         ylr8A6FfpM4laiQGo4uiB5TPwqN6dU8sCtL2Q6oLdNvg4N7WE6hDEpzSzsxh/hVlAcZc
         ilEb7LcY532vxrbjb3LQvls8lTceFz/n0wdIsB89dXMpHBY6TvtTxYF1I/G0yL8Kx9GL
         2kOw==
X-Forwarded-Encrypted: i=1; AL+hErHM+krmK/dnn5ZcAgX/R1iHXtldLohWA9anOPR6JY57m7Z4Ktn0ocOgmSGzAVvEw1FJC0bzVfwfdD4=@vger.kernel.org
X-Gm-Message-State: AB4q+uE+TtPepwZfShnVzAkgfDg0UQL4qL59eDfdSa428JLA58JmwqG8
	iypV5KTTBexk+/rxJsepeQB7X9/gqASgjH1Rl109xt9rgK4D6rXs/JkS
X-Gm-Gg: AZFdTZdp5aWQwP21oNJ4S2U0wMdBWpcdgYYQpiqHcooM50pLpfmMfJcxBdqRLn1J8Yq
	7qfEsmVBsfOKOXYiNdmQn19jicucRl41nUX+zHewyLu6K3W9tgUvl3Ebce1uuHqxrFDuGtHuGDD
	pxt8l9JSm4Yk8I2m5muXWqBzrRberfAG9pfyyFyEXdFxzQghMKblFdlQqHAvntqqBLaZL6qaAZY
	9szqLKIqfo1wlcIR1chFoGne5Q3Uw9IL1NRexFlDOpcwhA+LDDWgz3e2DoAjXzU2IUbGKdMZX/3
	da9Supxpwv2fRwla0lFMODXia50yBNQqOEd+YweF4pt8rxJQJUQOaogbHLfhbF8aNUzSaRI3a7j
	KIkymNoYRtufX9aPMB0wTYnr12WX758MchbXMbPDF97zWQtxBJ6S2EOd4ZiVUHbsL61r23I09R/
	dPReZlzmfyTFwhBP1ssqdkm1C3x8oI1Hp55cZq7CzXd+E8j98OEYTaF+XfIGRpleNZr9+2a104/
	EV8c4j5m0xVkgBcx6bF0A/Lj55J0Y+l9KkVGEiBNvm+G4pN0xcQTrkDkEEd45t8DrErQUu9IY5H
	GmNzpZhwi3WolCiDzv29pJ0XYut/JeSDseOwOaRvfH2MW6GOXb3/CHANlRQRMDyldIjdKhHGRD/
	UWoG0HKYP
X-Received: by 2002:a17:90b:264e:b0:3b3:cae0:2b68 with SMTP id 98e67ed59e1d1-3b9702a2162mr2180224a91.48.1797532470060;
        Thu, 17 Dec 2026 10:34:30 -0800 (PST)
Received: from [127.0.0.1] ([81.88.147.213])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b93488cdccsm18276893a91.0.2026.12.17.10.34.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:34:29 -0800 (PST)
Date: Thu, 17 Dec 2026 23:34:16 +0500
Message-ID: <179753245627.66258.7390731142033341851@gmail.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
From: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
    Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
    Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
    Neil Armstrong <neil.armstrong@linaro.org>,
    linux-usb@vger.kernel.org,
    linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH v2] usb: typec: qcom-pmic-typec: wait for CC debounce in get_cc()
In-Reply-To: <f6a287f5-a924-4051-bf74-275dc1ed97f7@linaro.org>
References: <20261217115826.66055-1-vladislav.poplavskiy2004@gmail.com>
 <ddc2c343-78f1-4728-a847-51a14ec2334a@linaro.org>
 <f6a287f5-a924-4051-bf74-275dc1ed97f7@linaro.org>

> In fact logically the debounce_cc flag and the workqueue should be
> unnecessary.

I dropped both and kept the get_cc() checks from v2. With no charger
connected, the Xiaomi Pad 6 powered the hub at boot and on two
replugs, one in each orientation.

When I unplugged a charger from the tablet, CC_ATTACHED was still
set. Both TYPEC_DEBOUNCE_DONE and TYPEC_ATTACH_DETACH_STATE were
clear, so get_cc() reported both pins open and TCPM detached.
I didn't hit the -EBUSY path.

I also saw an intermittent data role mismatch when plugging the charger
into the hub. I reproduced it twice in four attempts with the old timer
in place.
