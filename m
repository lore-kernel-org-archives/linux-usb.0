Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796324283;
	b=h17zKwMabbkXcGWh0eDJ2hWyd6TCgaKwxVbU60uw0KlYhGBEsyHQdY/khzXFS4vDYa9T
	 vnEr9lkZxLGnZVwwh2C4KHugY0vK9PBLIQvBsxnxDKBqGwjT/m1rZaG03s6wjJB7M+Mcu
	 Itp5mQqbJpar8FGc5hieyFMd3EnFMw3pdH64f5ftdKLD+HmUN5hjOjavhzXHBYQ1PUSxG
	 KclBrvJl87u8jsxGpxx8+ywP0ZlXrpp88oB9Kn+IGYULbVOGDhz7ZDLfyELgf6f4WTu9d
	 eRc1dEIbj00V+nH8zhkZSZylbjKtcneHM+7hFgFFTU4KPFJmTIOAS40hpgKJMwKnxWw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796324283;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=NONCdbdzvsY1jQyvZEvfik8ZCQ/2d5lmGaMMj1T4fzg=;
	b=YKNOMlSEYttmc1CqmLZe2blJgoUC2fku1BzcUBzICW4OdGJ2Me1Vq51p/jKQ4GvOVD3c
	 Zn9OKx2YMqtq85FfLTlMropVqlNeBsS5p9TGwnukK9J46fwqLdWZvRGCA+RjCd4eICwlK
	 a6J0yMH7gnnynE+vYEtHUyenF9eHNtu5JYEkQIC38TmoSL/iRg4F/827hmdZzUJbdNV3z
	 v2ADK9+hH84rE7t7fWThgzAICHVbb1plkNdgn0O5SsBMCf4eg6/K2Gd9Mp/IL+63AIrvE
	 xWUW42FvHihMG+IJ4tQHpYDy34kt0toDRuBBusxMEvY9SLriF7V+cmZJahAMeBB8bhA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="CugnYa/2";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.180
Received: from mail-oi1-f180.google.com (mail-oi1-f180.google.com [209.85.167.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 154CB606A682
	for <linux-usb@vger.kernel.org>; Thu,  3 Dec 2026 18:58:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 154CB606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CugnYa/2
Received: by mail-oi1-f180.google.com with SMTP id 5614622812f47-53ec9237600so73503b6e.3
        for <linux-usb@vger.kernel.org>; Thu, 03 Dec 2026 10:58:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796324282; cv=none;
        d=google.com; s=arc-20260327;
        b=FDNm4lCTOJf2/Y8uOqyYJz66sthLMvweO/M3lSz7dfoMG3ZP/43gNpbY6d4QT5sl9u
         7NBxFOxKXHICaNpAlfwHBE8z/kLs36q1/4Qw1C1Y323O6qGXGwN5yGEH2dvaJVOsfI+c
         5Szkoaz/hP4pOTmh8T2nUxsQWUEijEuFSjMBChC8rbYpR2wSZBo/j5xSIWyFo0uwDRbM
         cEMPkmeYDHDVCdrbMJIhogvnyDtVrBAoKLWV0uUhUXM//mPfBLArtKdegkd7UjYZr2Bu
         zFzSIg5C/W0CHk1heSGmxrDV0rRLSy6rcjtz2pAzSRh40y3Rjw4HZe9fOzxriRM85p4I
         ADCQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=NONCdbdzvsY1jQyvZEvfik8ZCQ/2d5lmGaMMj1T4fzg=;
        fh=htVdbyk33Jm+ZON6iShshp2wdwDBxzmMxu0tVnmO/eI=;
        b=axpBk3CNg6jyEBzw8AFVGnp4y+P+P5JKhAnHXC/vWG+YolUu7aO96apXNOCemQTnyN
         YrULvhINHq0sl1vF/FR57mJe0PWI3q25uy7WL/cKL/iBBEpWcuYTO5UxbWhu/vVNL2lg
         bnGyrjO18eoYsEAxrckaw4THkDFN5MMYcNjmr6YaoeQFLzYzN576oAhsg7YY5G5hKtmi
         +G9Y98Ti30nG4Zr4Ias83qKhSivjwDDJm9V0v/+WznQ82Aj90bh3GjC1TvJ4/lfT6av+
         6WlE5oHLEWRLVoSEL9TUyknCUgD2y09n+n/s+TbTPElJjqYzlhut8gFbtslYyf7gZDNn
         b8Mw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796324282; x=1796929082; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NONCdbdzvsY1jQyvZEvfik8ZCQ/2d5lmGaMMj1T4fzg=;
        b=CugnYa/2XxNmG7D+P+thE0O07IA868pr4qp8mD/N3RL+zR73DX/gIERhe7JMQl9BI0
         A+7rMDNn91Lb66j8uxodMvCX07NrZAA7iDv1hNn5d+wfJGiIQBvGL6nhTJQZohIQNP+f
         USaG9c9rkqHJO1JvEdq5+RSQAbwL61aaxxFiSieSUYeRfkn/nZJ1eYhOynzOHEweDOrh
         ydMK6k5pnkHXoHd1bstM6tRQjdLfpdysuhxgGc1XTa8PrSbbvWlhVC6z44QaFrswAUBb
         FUPBBmMJhKP7Gxraw4sJnU7YPoyQy+GaodNWnrtdwRnYDUNqUc7En+02h9EYNSNpAo/4
         ypsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796324282; x=1796929082;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=NONCdbdzvsY1jQyvZEvfik8ZCQ/2d5lmGaMMj1T4fzg=;
        b=CliK5LceMZIZPpDdDe3dnFyH6vavcnxrJ6ODrHdUouVdh92rnGJHI5xMg7gvrg2utq
         798VMj/OcXR+gf4kUfUtPagItVR8YOeRdn0hyP4FAaz5ETXcN0/Y+62Eh6bzJTsb3h+9
         rvYXu2PTO7B6Mjwstwv+F1QMMCeLfk8IzC62YiI4jVLh4IeXBqITpSxZZskp63Ausgcl
         8shzZq8fdSP9cLomLH1awkIgpGp2VSgWJGgx/rn2gPMYpjNqMJYWye0wP3yJmFietDV3
         bP7CsxJQgiN8UGbF0OAkEW4AC/uBEMsGUfy7/TcRF8lwd9EiD1OLzen0Qof5dH5qGj2F
         cXTw==
X-Forwarded-Encrypted: i=1; AL+hErFl1vN42gYe3mYgqtc45n4ai0x6kyVHy42kBTH8/l0bkZbUm7FTqLzFmj10JIlH6sWvBnbL3aJhOgQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/p0z8DuqJ3QeGEmMPcEK37IXYHLZMaBgliJN1v1XHQW3Zyqf5D
	R/NlReBmhD3gj7Sy3QLGUf6BPrrW3GcuuojkWTQD2+5U1hDqyMmJxjY4gLycVed6Uc8rRZGGu1N
	vIFZkavXjf/g8F+PE56tpyW4Eo6I1IMc=
X-Gm-Gg: AZFdTZdd+yGrirTJt2QRKKSnsMARnEOMzif83AZaPRU4z4QHpY+w9HX8hKQob21eWWs
	PNalrxLTRKoNri2MD4TESIUtUeYwqOv2rXq9HyaroxsrCI/SJZRa+pBWWH0LgaflrseOc0OydLF
	zIJWgfnJceLudwsT9zSKppg4bveaB1XRD67Pb18/AeEve+9PVCv7n6Da81WjlSCVwZjgJiyCSwq
	iK9OLw11fxmn78jDMckO096IQmOTopLlVb0+6EGHSatgJcRbkQH+TTZftriAZdOHXgKL2ZT5vuz
	IJa02uqywfYmzTzpEQtFXkvCve9+aybykadew0WR/ZvayNBLZ8lCe8rcXtA//lYQpuG88mO1qas
	EhIC5+mIQPYrgR1UWFETOLmi9NaBERA0wkwEEaM/9t1Z8cX5iS2sLL5DvaRVkToA2ow==
X-Received: by 2002:a05:6808:4fd3:b0:564:30ff:6cca with SMTP id
 5614622812f47-57a0c9c7e91mr53715425b6e.60.1796324282017; Thu, 03 Dec 2026
 10:58:02 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Thu, 3 Dec 2026 10:58:01 -0800
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: getfeus@gmail.com
Date: Thu, 3 Dec 2026 10:58:01 -0800
X-Gm-Features: Aa3M54rFaCNeaNJ8zrXOCnsFXAmTnbwpSnc0rqHpMIp0K8DHSmNDzxFYMYPAxBE
Message-ID: <CA+m4KrD==FhrmtZtu+U9bjRX2ySxCVu3C43eRbHQ2a=5RC0vTg@mail.gmail.com>
Subject: [PATCH v4 0/2] usb: typec: ucsi: gaokun: Validate and defer port updates
To: Pengyu Luo <mitltlatltl@gmail.com>, 
	Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Hans de Goede <hansg@kernel.org>, =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	"Bryan O'Donoghue" <bryan.odonoghue@linaro.org>, platform-driver-x86@vger.kernel.org, 
	linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

These patches distinguish a failed EC UCSI_REG_READ (0xd3) from a
successful read with an empty update mask, and move the connector
fallback out of the EC IRQ notifier so a later USB event can run.

Changes since v3:
- Remove redundant runtime count/mask checks and an unrelated rename.
- Explain when an empty USB event requires a zero PAN acknowledgment.
- Regenerate and apply both patches against the stated usb-next base.

Patch 1 supersedes the PAN ACK patch (2/2) in the earlier platform
series [1]; please do not apply that older patch. Its short I2C transfer
patch (1/2) remains independent and applies with this series.

Both commits cross-built as an arm64 Image and modules. Host tests cover
EC read failures, empty and matching updates, per-port fallbacks and the
PAN ACK bytes, also with the short-transfer fix. This revision has not
been tested on hardware.

OpenAI Codex assisted with source review, tests and drafting.

[1] https://lore.kernel.org/r/CA+m4KrC4-oEkg2_+_B=kn5ObqAd1ZB+f+hpe53Cmqx47LHnGDQ@mail.gmail.com/

Thanks,
Lee Youngjoon

Lee Youngjoon (2):
  usb: typec: ucsi: gaokun: Distinguish empty updates from EC errors
  usb: typec: ucsi: gaokun: Defer missing USB events per connector

 drivers/platform/arm64/huawei-gaokun-ec.c     |  16 +--
 drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c   | 135 +++++++++++-------
 .../linux/platform_data/huawei-gaokun-ec.h    |   4 +-
 3 files changed, 89 insertions(+), 66 deletions(-)


base-commit: 9357829ac604c28510b71b154cb6630af81226ff
