Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796166977;
	b=yoJa7nJS0yHDuPny3u+KbBYQ4ETCdcOzQ3Wm2bIt1eZv/X3TZb6AQulCaw77ygvF4IDv
	 1pbS45RG+FDWdtnvesg8EjX78ywQr0ryoVXbyPmkYp9XV7XNi5Owu3NrNOVwCyuYKFStD
	 sYpURd3NaNDNNwXiBeO/WX7SPCXQqebt6A0MFXumMGPHgKaLncf9Sg60cPaZ8yW3BZaH9
	 Q8FVl3n9Jo/vQl6EkkA6yLc+A4R7NaHzi3mBW6scrZWwzsjApW2wuLZa2ZcdF4q/RSWqh
	 QpXBSzn+JgtNqHORzhiNymRNtgbRvgNoBMhMak0WiQAVq/iI/VCsZTIMOdj8sfV/4qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796166977;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=mYGRyJPHl58Y66xQtC4Be8eHr1F8ZuYG9DWSHlyEkSc=;
	b=pKza82up5Y19n6oGXvx/HX47rSIZdc++/LA6QLP29RFZcLl7e8hwej070BNaK5nDy/Iq
	 vyqlS3IHEUfBeFxYJyMdLanPpYnSAiUYIAMsXNKro5+gEXm3qgcYBJXrtIfZq62J6r8P7
	 34LpOTiYrHi7E3M4ZayS5gKLDi3tQeNyFidLz7t4TB1NF/UCpmM7OvnYOwalKqSgmcOAl
	 J14yBUI1Z4CHyXjQD3PZnF4wsFrgJhdB0874d6UBeZSzUWhMtMkt+REan/851t5RlcZ1O
	 QyAkJgI7Uk9dLSrnoWs0EGWuggUeJ1GIna9RyioETB3BDKadAFoK8cTLjPXP4/wLoRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="b2ueiTP/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DA92606A31A
	for <linux-usb@vger.kernel.org>; Tue,  1 Dec 2026 23:16:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b2ueiTP/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B78DD1F00893;
	Tue,  1 Dec 2026 23:16:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796166976;
	bh=mYGRyJPHl58Y66xQtC4Be8eHr1F8ZuYG9DWSHlyEkSc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=b2ueiTP/ibOqJQ9SDc79rL4xPVifauMJ5+W975NJguUkUJ8L8ei4tzzIIoJdZ79EB
	 uz6OIVEt1iBgSn9k7q7HkOw1OleQYKqp+48su3AyeMShrXkQYB9aGnWfBkYxYDHiHx
	 OwDJVVcC8Ah/fURFftHN3wJepw1K0AD9IHVEgEAjhGeEaiznGqexjYB5K5Hz9OmsO0
	 5tt1xBKDEqhEcK9zMAxac4XsiBPjvup/0xRI6x1y//vvwYBBgA27vazvlM7Ze/96SL
	 70eAweOIZfec9hEQe2HXaeib7b4fDS4j3bRWpuxVLMG3YCxd/vMujV+iN+WObzSrWu
	 KPsZ/vl0FKgnw==
Message-ID: <sashiko-outbox-244377@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 0/4] Add larger page size support for USB audio
 offload path
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wesley Cheng" <wesley.cheng@oss.qualcomm.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261201-16k_offload_v1_b4-v8-0-aad08c457d7e@oss.qualcomm.com>
References: <20261201-16k_offload_v1_b4-v8-0-aad08c457d7e@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 23:16:16 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 4-patch series:

- Patches 1, 2, and 4: no issues found.
- Patch 3 ("ALSA: usb-audio: qcom: tag sideband endpoints before..."): 1
  potential issue (1 Medium)

A detailed review has been sent as a separate reply to patch 3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201-16k_offloa=
d_v1_b4-v8-0-aad08c457d7e@oss.qualcomm.com
