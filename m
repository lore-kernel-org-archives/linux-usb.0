Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797449809;
	b=PDxongr7UF8AHlyRcF9xUHuvvnSqn2pvhUsoLmf8+0iHR7OzfGJQSY2Xk7/bjnsrWYvq
	 WavYtanwLF21v1DX1zV6ngNGOG/PEhVJ+L4Hes5bgb2Ohq5yHM0wN73JS14ypQeWw2JGM
	 wP5adE4K+OREb5OnnoC6r7png2FDRWXRdHPQYtT+i0woEInkIgSIB8x6/C7thhfxVNqqB
	 1ecJUYtDaJg8ykMIlLp1ZCmCjPWuWevqDqPRo3UTmn30pMvhMTEP/lv8ROFEjpKliu3sa
	 5ff2Bcq/8F99fdUIh/qxP+JbGKw0Wx/+qzM4cTuLYjvlXlYaWgwrQnJOGi6yCafFUrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797449809;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=X/q4ys1QnevJPubEjoNKq4QSa7TTvT9fmJRtEtNjCdU=;
	b=JwzTzIr5s6qjWRNKJ6dn7kdqPcCLm1D6zYraNus7GcsHl3slGT+7woGGAKv7iS55hZly
	 1aALhquWY96I3rTdNyUT1RnB/Qc1dq1uXJTc5i3MNBroYTkglLDSQhldEa4+OzZ8zSLcx
	 TY01tZLI+fyKeo2NWBurY5EbBvP3YjQp0TvpfdFP2JgZmguzO8gPgc5PrM0A1JUeS2B6f
	 PAmTtXNg+kc08mRD86sDqj2KcHfvOiCgO2i0H+Py54lKInwZdMGUnyMoiAvH73bzpQaPh
	 r/6SdxeJ5g/rBPM3TbfLalkOom7l8Q8pw190aSJDEU5H49ut7KpmwHIj7gUDp2864qQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eWhZ2IpS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB3A0606A33D
	for <linux-usb@vger.kernel.org>; Wed, 16 Dec 2026 19:36:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eWhZ2IpS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 620281F0156D
	for <linux-usb@vger.kernel.org>; Wed, 16 Dec 2026 19:36:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797449809;
	bh=X/q4ys1QnevJPubEjoNKq4QSa7TTvT9fmJRtEtNjCdU=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=eWhZ2IpStDqQ1WxcaTWSQNPZTGMC1jT0uYFjlXtNz382ZwdKkV3boDbYfS2qQPDvU
	 KXB7ipl84kwKNkiM2x3PTcj637wqsNhrHRQG/HqkeB6UEV0z9kNNwHeiqiR4rMzkAu
	 HenvEv+VP0LJTmz+wD4FWCbAkJ5v68jueXwkr5R4siLmlJxKOdgctq5AhfVdF5zxd6
	 9GUB9X6aYV8siYKSqUbbmZNKAlg61Y6KGPRtY28ej6vVsc/JRDyVnFqjzJt0VrS4BQ
	 9z+Xc1wrqsq3Zt8ataEbrmXHXSSid9hfOBplR97PjYcnGbvh3ynuDN2hO6mOvsJdkF
	 hQ3IngVlp06hg==
Received: by mail-lj1-f179.google.com with SMTP id 38308e7fff4ca-3b8ae479cfdso3879941fa.1
        for <linux-usb@vger.kernel.org>; Wed, 16 Dec 2026 11:36:49 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFBB2Titi9WV+HU4Q4ot9gWBx4kc/BClTTw4RUDrY+WqbG/MigmXBoIWh5IYYYBLAZpLX18U1gfeq8=@vger.kernel.org
X-Gm-Message-State: AB4q+uER481gE+Ak/oeYlCKTZ/tXkmw2kWXLErOTzw6mn5VLY9g31A3D
	2TxKJH6WPf092/g/eZQhOowbvxDM0bQj5uFepTAp466NZAMTiBWn6Zsdja/ndhFuSZPsyyEHGSL
	In10FbcFZ2369lRxVnQlxjTtYFemgzO4=
X-Received: by 2002:a05:6512:34c1:b0:5c3:a7c8:7bc7 with SMTP id
 2adb3069b0e04-5c5555057bamr147612e87.9.1797449807864; Wed, 16 Dec 2026
 11:36:47 -0800 (PST)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAC0=j05ND84d_Fe_FoFcKGVSK=oE07rBr7nQPnLSQWpb0bPmKQ@mail.gmail.com>
 <CAJZ5v0jjfPcZX18rU=kqQZFAHqa7GFQBJpjn6w3T5UOyBYY4Ew@mail.gmail.com>
 <CAC0=j07nyMQudxDCwgZMMNrwaOUHsx+DMbPqSprACTY8zcTK+g@mail.gmail.com>
 <CAJZ5v0iZKeRPogmZZs=JHEF1kzneDmp25Wd92Q-30ML+aGSnFQ@mail.gmail.com> <CAC0=j0663XA=giCNK96icZsK82G4g+xKN50qfWKZSOs-FuQMow@mail.gmail.com>
In-Reply-To: <CAC0=j0663XA=giCNK96icZsK82G4g+xKN50qfWKZSOs-FuQMow@mail.gmail.com>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Wed, 16 Dec 2026 20:36:35 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0hVHSfLrQ6hu9Fyuh_RexJ=n7m=HUqjqWMh3LibFMEKzg@mail.gmail.com>
X-Gm-Features: Aa3M54rHqRgEngrAQQlPpZ5tJpxtj4R11j2WfoFOCFehg_6wk0j8xmM-1IqJcZ0
Message-ID: <CAJZ5v0hVHSfLrQ6hu9Fyuh_RexJ=n7m=HUqjqWMh3LibFMEKzg@mail.gmail.com>
Subject: Re: [REGRESSION] 6.f12.119+: USB-A ports on ThinkPad T480 lose power,
 EC.PUBS power resource left off
To: R H <rhaag71@gmail.com>
Cc: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>, christian.poetzsch@kernkonzept.com, 
	linux-acpi@vger.kernel.org, linux-usb@vger.kernel.org, 
	regressions@lists.linux.dev, stable@vger.kernel.org, 
	Sasha Levin <sashal@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 7:41=E2=80=AFPM R H <rhaag71@gmail.com> wrote:
>
>  Hi Rafael,
>
> I can confirm that the USB power regression is resolved on my ThinkPad
> T470p with the Debian 6.12.122-1 kernel (6.12.122+deb13-amd64).
>
> Physical acceptance testing included:
>
> Booting on AC and battery power.
> USB flash drive and external hard drive enumeration.
> USB hot-plug following AC disconnection and reconnection.
> Suspend and resume on both AC and battery power.
> Lid-open wakeup.
> Hibernation and restoration on both AC and battery power.
>
> All passed. External USB power and enumeration are functioning normal
> now, and no related kernel errors were observed.
>
> Thanks to all of you for resolving the issue. I appreciate the time
> and the hard work that goes into it.

Thank you, and you are very welcome!
