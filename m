Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797414110;
	b=KAtGcMaA3YSh08Xs9jsPlXkUTUl3dtWJrzW7pOZWqIEd5UJ+wV92CdtLauHB1M9Z1WOB
	 aKReISOhVaQsyucADJElwIWgnQRhFOm5E5zk9kD85p55gUBRJ1vOB0d9frBpoX4FrXjJE
	 pozf84VzVdldSSe2hoa/kfPeg5ArNvAp6asSOb2Y6+weXl4iB8h9sX5v9J7CHpVGgkDX3
	 jvLXQVP8nQWlpwZ4dVI48vhstn7PkAr0bjJxAd/9hXh5+mOH8RQ1YQVfcxQW/hnQ4Jvtx
	 zFLCIUGKlHQdJBP7ZzI3c9TlNvFu0N5nTeqE/2ZTnuFfrMq4kmuZ579syxAZvbf/qqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797414110;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9O0bcTuy1e3A57HwK/lgaU9G4UiNUWVrqYbf+Aa2L3Q=;
	b=O4GuHRYCUTJ+u2eELd1zAECMw52iKTT8YAmEF9MdE0tv5Awe3UCruIUe4bft27k5jB5Z
	 zIkB1+1XRhIcQa+CCDNkGYN/yJzx5z8Rp3byH5WReY5Uz8e+6RThAlz5vVu7hSZ6J4rKu
	 VwK8HAEqXYA+kr/PK0aDlqp4GmLEQNdx9gD7C12QhyC0ZEHsWQweMy7hE5x2H/b/Lpb3X
	 MVtFFUITJDM+/RGFECR/UaKm60ZOR6W5RnRQ+M2iY6jAEBtLiysmdbe4YUv0Whj3SNoYu
	 /pA5v5aLxcBhfqR0q7W1MSx9BM4xSRpOk+suTaZuagKqDFt5T3QL4lruh9X6Jqcj41Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eSvqbINa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7D98606A326
	for <linux-usb@vger.kernel.org>; Wed, 16 Dec 2026 09:41:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eSvqbINa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F9871F01565;
	Wed, 16 Dec 2026 09:41:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797414110;
	bh=9O0bcTuy1e3A57HwK/lgaU9G4UiNUWVrqYbf+Aa2L3Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eSvqbINaq+JPXQv6u7nQ+LMns0oh0G2XOkrDvKfmF0nGRW0HS7StYaVWc8UMjaTSS
	 o5Z/e0+9V8kg33kmYL+bqt1uaQFlctSMcN/iOyvZ1qwmWetCV+ZYhygpDYm3oI3F4Z
	 GVr0k++pPG5q7kts0jTpwd8yiEMwwa/pTnySqz6pFQedllJYeVPjBqWvQ+jIc9JO4Q
	 4UupV5pGOKkqnEfzMkoyPM8celJ5oMX06lJcW5OvHyAE8tjgh6AtQTUjBqODqJvP1w
	 FFGkNH3Cu8Icaa0XZzf70CchXJq4djp3VJB8UKIaQTbEmlZ63431rnRkiN1kIGASi/
	 bLLkWlAKBjt0w==
Message-ID: <sashiko-outbox-272660@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] thunderbolt: ctl: drop RX frames larger than the frame
 buffer
Reply-To: sashiko-reviews@lists.linux.dev
To: "Thomas Fourier" <fourier.thomas@gmail.com>
Cc: =?utf-8?b?b3BlbiBsaXN0OlRIVU5ERVJCT0xUIERSSVZFUg==?= <linux-usb@vger.kernel.org>
In-Reply-To: <20261216093125.163401-2-fourier.thomas@gmail.com>
References: <20261216093125.163401-2-fourier.thomas@gmail.com>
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
Date: Wed, 16 Dec 2026 09:41:50 +0000

> tb_ctl_rx_callback() trusts frame->size, and uses that reported length.
> A buggy or malicious NHI can report a size greater than TB_FRAME_SIZE
> making tb_crc() and the checksum check read past the buffer, and
> be32_to_cpu_array() byte-swap (write) past the end of the dma_pool
> buffer.
>=20
> Drop frames larger than TB_FRAME_SIZE.
>=20
> Fixes: f25bf6fcb1a8 ("thunderbolt: Add control channel interface")
> Signed-off-by: Thomas Fourier <fourier.thomas@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216093125.1634=
01-2-fourier.thomas@gmail.com?part=3D1
