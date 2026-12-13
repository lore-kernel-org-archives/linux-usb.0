Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797154556;
	b=N0UNSi+JdcD9dLhY+FDdZ9xAwg+6qd8lYGf47/D8WrObUZ2Mj7KCiB0DC+qIRN+pXKbm
	 8NdSNM+7xMNcWHTkwFVr9Fwhb5brVal7Ak3eHEsSSHdNvqwiZ5FtMl1wIsD1VqLsQ2b00
	 3VdHVIl+vvOJLvQm1tKQLX1MacFrwQEIpN+JH+Qf4qAVMG1JW33ojCMXoaZ6w9cCbcYAK
	 MPRrkuQJfTgwKmCB0a/HF2P/4C6TMgFNlNa+fYJQSvjSr7Vxh/2fjHff7gdLbtqh8Df/x
	 PjpICcsBToKOJIjY/7csQhhmlvs1qJQX5YHjB7YsQxqd3p9TgaboJThoDPEfm0PHWgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797154556;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=brIbP1NDuOEspYobFF2ExeHK73M1PPGIHKXuMa3vJs4=;
	b=uMD45PZhXiRUQZde7/aBnUyNxi17Bhnl0bcvwLrIIM40eflLoBfoyRhtFFjaOs43SIcs
	 FUvH/pJLAmaZdj4/MK071vlR/x4JXOqmFlaRWXCbPh2tNrAED7+Q4Fx0nzqiV7DNqFF1q
	 dyvR+ZlBQKbUQ2J9tffFKvWKzbxsgSYPvP4H66S4RglFNFoS4jhqko5sfFxVATwcomxwa
	 PKELLnH1OEPk3zDlfmX0noBz4o5kg9nRwVN70AORTMe9ADr8KOgkTYokwCxec9inq/V+2
	 iNLeBKd3Fy2/6yRE+7CwFEfVTrTSSX68xAQsTWn9bSK+pjFgimXZVe+TsOePO3wlqlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iOmmB2sF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0259606A32F;
	Sun, 13 Dec 2026 09:35:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iOmmB2sF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 355261F01563;
	Sun, 13 Dec 2026 09:35:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797154556;
	bh=brIbP1NDuOEspYobFF2ExeHK73M1PPGIHKXuMa3vJs4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iOmmB2sF50vl8bwZ1ufWu8R52Ej2RlJb6ZnMY04TcupQxjPSmFj0QHVRWppE4iI/4
	 wITjMSQ7tVAOVgi1Msndg89yQ1ZFQxc381V2yaNupgKIZplvByBYsyL2fdcfodVG52
	 bnd780gxhcOIOT/K/ul3KhZKw8qzNNRThmwV0HWjnqh0kmvDEUkTvfAafEXEbuVKCt
	 XckOE7iSttOmVj4nCl8LqyLnyTBPUpa5BM0Vos8Cj43aa4V1Pie64bqAmybqdtp3io
	 kipKs+SusR+sl8Bmrx5MD7CAvL1VgTB3DRsj9u+08jb4QJvDZxujQyghy+JWcTHa0N
	 G+Olct0MBnEbQ==
Message-ID: <sashiko-outbox-266573@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 00/11] Add the MediaTek MT6375 subPMIC
Reply-To: sashiko-reviews@lists.linux.dev
To: "Venkat Yadlapati" <venkat.yadlapati@yahoo.com>
Cc: linux-usb@vger.kernel.org, mfd@lists.linux.dev, lee@kernel.org
In-Reply-To: <20261213-aries-mt6375-v1-0-ec9d2d66f980@yahoo.com>
References: <20261213-aries-mt6375-v1-0-ec9d2d66f980@yahoo.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 09:35:55 +0000

Sashiko has finished reviewing this 11-patch series:

- Patches 1 and 10: no issues found.
- Patch 2 ("dt-bindings: power: supply: Add MediaTek MT6375 fuel..."): 4
  potential issues (2 Medium, 2 Low)
- Patch 3 ("dt-bindings: usb: Add MediaTek MT6375 Type-C port co..."): 2
  potential issues (1 Medium, 1 Low)
- Patch 4 ("dt-bindings: mfd: Add MediaTek MT6375 SubPMIC"): 2 potential
  issues (2 Low)
- Patch 5 ("mfd: Add MediaTek MT6375 SubPMIC"): 4 potential issues (1
  High, 1 Medium, 2 Low)
- Patch 6 ("iio: adc: Add MediaTek MT6375 ADC"): 6 potential issues (3
  Medium, 3 Low)
- Patch 7 ("power: supply: Add MediaTek MT6375 charger"): 6 potential
  issues (4 Medium, 2 Low)
- Patch 8 ("power: supply: Add MediaTek MT6375 fuel gauge"): 11
  potential issues (1 High, 5 Medium, 5 Low)
- Patch 9 ("usb: typec: tcpm: Support BC1.2 charger detection"): 6
  potential issues (4 Medium, 2 Low)
- Patch 11 ("usb: typec: tcpci: Add MediaTek MT6375 driver"): 5
  potential issues (2 High, 2 Medium, 1 Low)

Detailed reviews have been sent as separate replies to patches 2-9 and
11.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-aries-mt63=
75-v1-0-ec9d2d66f980@yahoo.com
