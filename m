Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797576746;
	b=kOKPgNuUc6HHJFxLdpMJGy9XUbYEg70skENRGIdph9BSck1ITn8Mxe5Mzb6xFthm2Oic
	 pccWvJpNLYS1wxcKX/hyoEUSlrO/XgmNfDGKouEI0L0Uvrn+MLjjMbuO81K0Zo/iltwio
	 fusRZCQncWyLz8JtsXNnPZ9n1KwP9ZkW6Kh4sudlLiRdU0ZHOiq+7ny0Dli9omhHqMnQR
	 2Y7bQjVX19wG3Af+Q7FMmnfBx5OUk1lUiwzLL9v0O36UJlmCrghDL/KVS1oIGqHubIWXP
	 8VKPv1JFgTQcUyfP7HSoA+6E7lJRVrC9t2aJqp5+aa3ch/TvRRUhntLm27bnLfbkq4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797576746;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Fqr51GGCpHBRzT856YwdOvKyRKBjVp08F0YtMaSNdnM=;
	b=pE5G+1AcN0zuzsdBD+Gjc5JHe6WxpTiAMUcIYiUWgtH+P+AZrslO8Mb2/0YgCvQY/DhP
	 vockPK3JCyyUwYZ6TjecSTYj3c+h9jPCqn+M7VVB2Kk4HroBM1EBX4znjURuBc9ZQhoGS
	 IFXvK8hA9CVKD2AOyZLGiBu48DqjmF4D0OQ95saczB6y/LdMB9ShzZqewXi3bEqWUPuqU
	 3oZ3DCE2MblnlHBr1TW4vkYaVtQNgxLuDMswRY3pNtfc3D7ecDFu0583BAq21D3c/CSfn
	 McvfzgazVZXceaGrOT4gyh593OSHPIysn7F1XOTPLzJPHDOZF1CCSy2KtwzPps+iL6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZFaZT4rE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F228E606A33B
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 06:52:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZFaZT4rE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 77E961F000D9
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 06:52:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797576745;
	bh=Fqr51GGCpHBRzT856YwdOvKyRKBjVp08F0YtMaSNdnM=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:To:Cc;
	b=ZFaZT4rEGHCM2eo/FC1oTf31LxCUfG6vEW4ZD+0lpzgPenUXNso3CgUV9H5kF94I5
	 N+aKBGGIh7Jr9eqfn8NfwFxsdnxfQc+zmdZE7tquJJGcoMMRHESSfLz4ERylcTIGu3
	 X+K9fUB63zCdYqhFrOSroCeGvI7zaW6HY99X//qfIrdz016fWjjLps5942zqiBHRtq
	 D0dyVJjgzGk3vzn5+HHuJ7XcmMMd5+bL0ULwGHn87h+zqWXLyt9gH9Ay2WQr2omxGh
	 CpYHPYPmF2EUax3xCETFpK5z/SWZq4cIoJLfFCVpvo731aGQVfx3zg8cHA6Qi2wKZQ
	 kTsfqyx6z/h7w==
Received: by mail-lj1-f176.google.com with SMTP id 38308e7fff4ca-3b02426c82cso15137581fa.3
        for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 22:52:25 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGfzr3OZjK4fAVQMYFBIZFBZbBhid7/50xkHWxlBZVH/w9uR39lytwoYs5FOymuSFn7ZK5IOp3odSQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEF8K2/kn37FDYcT3KQTKvoLItxbMqSPxywOfTnY3vAk3Kzz+mQ
	80xIJ0efDI6DvIe2FZBVqUZ9x+JnbZSjKZbaH0wttX8HgTJD8bRSEMjUmKylIqLU+5GHyYXNIex
	WqSixa6jQ9anJjIUKHXikYr3FULst7yo=
X-Received: by 2002:a05:651c:1581:b0:3b0:4272:9201 with SMTP id
 38308e7fff4ca-3bba5500b77mr10222041fa.7.1797576743938; Thu, 17 Dec 2026
 22:52:23 -0800 (PST)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213013127.3204917-1-alastair@d-silva.org>
 <20261213013127.3204917-2-alastair@d-silva.org> <20261218-thundering-automatic-sheep-e2ae79@quoll>
In-Reply-To: <20261218-thundering-automatic-sheep-e2ae79@quoll>
Reply-To: wens@kernel.org
From: Chen-Yu Tsai <wens@kernel.org>
Date: Fri, 18 Dec 2026 14:52:11 +0800
X-Gmail-Original-Message-ID: <CAGb2v66_gwFQgQ=2Q70HKrZBPZ6StAP734atWKQw1tHVsa_mGg@mail.gmail.com>
X-Gm-Features: Aa3M54o12KSmKOz5xawVQYhlf2C9ikptt7TNNHWMNzuKa7EjJqmSpy8nRmixYBM
Message-ID: <CAGb2v66_gwFQgQ=2Q70HKrZBPZ6StAP734atWKQw1tHVsa_mGg@mail.gmail.com>
Subject: Re: [PATCH v3 1/8] dt-bindings: usb: Add Allwinner A733 EHCI and OHCI
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: "Alastair D'Silva" <alastair@d-silva.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Andre Przywara <andre.przywara@arm.com>, Enzo Adriano <enzo.adriano.code@gmail.com>, 
	linux-sunxi@lists.linux.dev, Rob Herring <robh@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Alan Stern <stern@rowland.harvard.edu>, Samuel Holland <samuel@sholland.org>, 
	Maxime Ripard <mripard@kernel.org>, linux-arm-kernel@lists.infradead.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>, Daniel Golle <daniel@makrotopia.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, linux-usb@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 2:22=E2=80=AFPM Krzysztof Kozlowski <krzk@kernel.or=
g> wrote:
>
>
> On Sun, 13 Dec 2026 12:31:20 +1100, Alastair D'Silva wrote:
> > Add dedicated schemas for the Allwinner A733 USB 2.0 EHCI and OHCI host
> > controllers.
> >
> > The A733 EHCI controller requires five clocks (USB subsystem AHB,
> > companion OHCI AHB, EHCI AHB, companion OHCI 12 MHz, and MSI-Lite2 MBUS
> > DMA) and two resets. The OHCI controller requires four clocks and one
> > reset.
> >
> > Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
> > ---
> >  .../usb/allwinner,sun60i-a733-ehci.yaml       | 77 +++++++++++++++++++
> >  .../usb/allwinner,sun60i-a733-ohci.yaml       | 72 +++++++++++++++++
> >  2 files changed, 149 insertions(+)
> >  create mode 100644 Documentation/devicetree/bindings/usb/allwinner,sun=
60i-a733-ehci.yaml
> >  create mode 100644 Documentation/devicetree/bindings/usb/allwinner,sun=
60i-a733-ohci.yaml
> >
>
> Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Rob was saying that the MSI-lite clock probably should be an interconnect
or power domain provider. I would agree. The clock does not feed this
peripheral directly.


ChenYu
