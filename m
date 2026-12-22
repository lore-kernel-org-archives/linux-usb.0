Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797983725;
	b=NG1TieezuRxARC5DucL+nSJqF1+ReZ0NeFk9DNyRahxrwOX0EOUoMIV+eBSTKS/MsPzi
	 s9rm1TUnAMYyE1S/X5KBriJpt/lKcNWip42EH/Y8/BeuRmdsk4Q34kz2TahufJedFzskH
	 5QRUhiprRlQGxZo8CmiB+CDsvRLMO1taItNyW33lzmSM/viPG4oXQqCXm+84a9frsWFJ5
	 ZRQ/h5Lo8u/K1+dmDrtZrlkQ9TpKy8JSx/vrWBTh3xsp7TvvJNllvHdkLCXOJclA14Xob
	 tIr19ARq7TS3r0FJzgHDyj3cSjG87rExU9Sqqu8KEwJk0mmgaBIDTd31WixJ+Ep2f7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797983725;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=RiIxBXJglrDkNDrlBjsmeqpZ2DU9OxPYaA2lnZCSFpE=;
	b=S5/8ceuEsjvdH5p/aklAsrzmpFBZlHDUKIfhCxui3bFWCpYjNyPi2ZQMOGPwLTRJaAj/
	 Kz7ehyUF6M3XS27kjVzKtHO1al9xoM0dwnwM4byxntEDhQocYtd+b4HT7bDwzKvDEBlCG
	 4f6zSUe2XqPZ8ne22LVkkW1CGEVju17O0J1Izlooc3SVY/Vg2yGfIEKML9juhfNaK+E8p
	 VwU9UVyeT6mgL/DocxoIxDMGnROJr4wB3DK1b1ccbbySMORg3QPR41klvveRsnToOze/J
	 McYUYcb4ULerPIhvho4v9NEpkr/CbTRzmd1/aQLU73HPD8CBX4syZ3zJlBMu7nysa1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VBFvvNJA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CCE4606A31A
	for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 23:55:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VBFvvNJA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA8D71F000D9;
	Tue, 22 Dec 2026 23:55:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797983725;
	bh=RiIxBXJglrDkNDrlBjsmeqpZ2DU9OxPYaA2lnZCSFpE=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=VBFvvNJATukaOpRSbyisaaaLyWmy5Sogd5n/wbtZfvHH1T9ZsBG0kABjiEVNwqSSR
	 yE8nDTkctpQobxGXUrJ4+hXsQCSmpNhl7GpI/y8GVnxI7OHybU1/xtP+feiX6UF9Jn
	 kTE7SZV8sq3eXaQN8qXrqdkoo02KgAccNjfttAQoR1vBtISsAtKBqXXQ/6ew5lWFUA
	 SQo/viWbE5HnnjyMoh2qLfrI2MYjTqr/DEK+mbgqS3lDIbk/i8vmEblPr0b3UYdoKL
	 tl+gLby3QRvm3HlBlBz4yBGW2scoPCOba4/eAoJC0Gh99s1KYVEc0TFGb9KIWN66r8
	 uk4Pe2S+vhtMg==
Message-ID: <sashiko-outbox-285156@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/2] USB: usbmon: don't let a blocked text reader hang
 bus removal
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zhenwen Liang" <zhenwenliang@google.com>, linux-usb@vger.kernel.org
In-Reply-To: <20261222234542.3626363-1-zhenwenliang@google.com>
References: <20261222234542.3626363-1-zhenwenliang@google.com>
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
Date: Tue, 22 Dec 2026 23:55:24 +0000

Sashiko has finished reviewing this 2-patch series:

- Patch 1: no issues found.
- Patch 2 ("USB: usbmon: don't let a blocked text reader hang bu..."): 1
  potential issue (1 Low)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222234542.3626=
363-1-zhenwenliang@google.com
