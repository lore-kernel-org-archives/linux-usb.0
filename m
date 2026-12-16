Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797455798;
	b=rrFFmrYuZF5i2zmzad0JPDZdQALBOfpelmVsL/Br3eowKfA17V2o6ch5mlSkqC8DoHTH
	 Xa89GJTCoBLRSPV0/ve4pHbOu7lQmIN25MTwUh75GSeL8FW0sYPn+l/+8pG2kcgtSfJHs
	 BqbOdo27lMu0a+ruofPh0nCqdFI9XHgP1SIagnnxzjpgGBYoGA/iz8TDqel+5K3pvKTmT
	 mtOZLiKT9byE8b189VF9qGA48zxqC/wDjBUMwi1ZXMr3arKR1k0fgtlYc8ohJFDjsyXb8
	 dnO0bpUS2lYQcERA1/AFPe2VJG+SV88jTNzUB5UIGbQa50Y0wv4p6ZIHTvqFblpuyYA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797455798;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=cYvr9UlbUfFwEH4Pbqa7ToZGkt5AAIaimSMHxgjnV+Q=;
	b=Ya43iqxzt8yesZBT3/quoDgxvIxI9MvH7SCmupSTUTzLV7osA9sqvktnKAlew98nFkh9
	 WMBAtHPMaoUdUQ4qGHAd5evNt5VStKAcGQVfk1BrFN9kBSHKkE6wGVWJ1zZIqb0ruRaj5
	 fylyMRMyKxIDUvcQ9c5L2OdfWoS0XUibKeIFjgHPiWgxa2PvD5O067/so9WGtddVdIXkz
	 nB6JOoySBsSWsflOGmsDEpbB0Thbm13cWjve4ecE/N0ChXZ04T7cFJTgXPypReJp0Ke+0
	 mAoq1vxtvj4PuQkQKNwMUCIs+C82llESGwrf6AwFoT5P2A1U0m3YiRYDdk9t2+Z0NDg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vCll19sj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.51
Received: from mail-lf1-f51.google.com (mail-lf1-f51.google.com [209.85.167.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82FF2606A324
	for <linux-usb@vger.kernel.org>; Wed, 16 Dec 2026 21:16:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82FF2606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vCll19sj
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5c3973d9c4eso226766e87.1
        for <linux-usb@vger.kernel.org>; Wed, 16 Dec 2026 13:16:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797455797; cv=none;
        d=google.com; s=arc-20260327;
        b=riTqSj0v5qjrQchZEleoj9fFqnb0tp5SUrzZb0QW2lpTJorvgZBxLuFYsWoAB9ivcC
         O+ZeSzLHEzZlnm04Xrd1yXsYea3M0CK4pC4jJcq4AUkVMHHyeGPXDTmroilRA5iOE1a+
         AwIWVLedf9erfn7BwF4jxiGPsoc/Ox/FA58DwAynhqcBtl3hsIBxxbZLsvoFcXeKjPkm
         p26hJjb1ymWBQ+s7zYwPUsvD/DB5TfzxSza+h5y4o3f9ospVvUcrsyqVfhyx42c1sQ5n
         5haEUoEhgSh4rr4awRu+MsEqK/4YH1k7jvy7OpK56eIC27zF9OwsNgs4nAqKZD7XJa7A
         bSNw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=cYvr9UlbUfFwEH4Pbqa7ToZGkt5AAIaimSMHxgjnV+Q=;
        fh=ws+jC4fIFPTYIkxUDJyZr/I3z5Yat26Q/G4ttIcIkog=;
        b=LZ97r5qN1ehZu2zV9PaG2+oJaRoI6tTx6fmTWq/c4Rqq2caGsNi7MvpnmnimtpIEJP
         wS9qjQwlH0A08gNtpyKzyssP3pe9MMoAN25R58QlzwAi8O8HunH/ZrgM17ohq+dqULAE
         ScrL14DX0dJpL1T6BCtisqvvO8V0fmlpjRLgTf3Sp0+/n+razfN6EsrELwFgr/DsZcn7
         iFw0cA0t1Kt1svuxWc1OJMGJ8PCJ9Wm3ld8koaAj8k/F1tCqq/NREcY0AKIAxNOfZqNn
         3YkGSKyT4kgxJjYEXgNikFFexOshlY4qHPAHcE7Y3BhKnVL7sLU+ErrFpNBsT8bl630b
         552A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797455797; x=1798060597; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cYvr9UlbUfFwEH4Pbqa7ToZGkt5AAIaimSMHxgjnV+Q=;
        b=vCll19sjrjmekOQZcEusdjs3f7tVNx6wGWIZaqTaKv5Fruo/8X4ayPcwX5I2PMHafY
         o0Ss6gyGIEDjPh4yzh83DhKUmYF+KIiuWq5RdRfF8BBZaxCZ8jbftT3ywcnbx2B2q+Mr
         ePG9rw9Ee1A/qUZGJM5TGWZH6mg1fv4mqB+FebK1jBJCGNHZFDiDdbAkcipl7Y5KaiJp
         nrCPhrc0I08dC1kpPOjO7rOLAwY0bDYaimb5xnU97cpdNOfRXG4PbF/EupHxfwcvNlot
         I/bV5JYaGvA/kM7SWFummiwh2CuEVpm3SQ6onlo8zuvomqkBlXLaC3lva17wHUxtM7mq
         3JdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797455797; x=1798060597;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cYvr9UlbUfFwEH4Pbqa7ToZGkt5AAIaimSMHxgjnV+Q=;
        b=n3ZXCQ7eZIEklb5CMMfDdX5eQPe9db8twypSg7QzpHHAnLJ7xxdXiTEj2l3L7PW36m
         bKx2WhNo2Qh2xldCPi/MyY6KN+7z1cw0bt1+tINFKQ/nrxOuplT+4/caZC+Dh+d0LCGx
         OAsu+3jyWL5AIONIihwXFTkJoc/MuQJOTxl76mBOd+8H0uWCQth+pzaOZ4+tH1oA5QYL
         fRAHYQJggaD/nUrbWtPBgCgmBPjFmiB9QVGMJvdBX0Ks59JG/v7ECvusf/uSXb/WBqQN
         sOzOfZb38pVdwrkaZ7jlF9Le8Vm10qQh+UwFMSBwDIH02/tDMfuzqwQG94ZrH7hb4bWf
         oqDQ==
X-Forwarded-Encrypted: i=1; AL+hErFKhTTOnasDqeExFn900eqQmWjMrR/RJXpEMZLFgvQoKdOv4uGDVwgJT+Vvouf/RK+tWU/GVngGEgY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGqmISHg0t6GEwA0Ae+cnrAZ2S+Yf3ss2Btxm62QuZcSkcgvsVC
	IPdV4i/rS8zJzIdhRXASVC7H91dnhMbVkZkohDjXfBUBHzLK2wKTEYOSGVzhAKLUsc1e6jWKc3B
	NdTJLKnVo8auM0J6P7PvPmmP9TFzomVM=
X-Gm-Gg: AZFdTZfioA3BnMUUvfgfUYAvey1iVJnZ12TKcRaU3krQ8QNYTsD64Omk6dvGKwU0xAg
	eZVAY8umjnXjsxwgp4FIo3/q4eayV45KACicTt2BjgsoUVZHxR2vxYd+FmgAZWoEaPhYtr1qei9
	bjfjjlQpk+3+g7pTRL8sAgYhzmp3GPhZ3DvvNovbk255CVZllikWyamwpZY/4YAP8frvWeym1lL
	YDoci5Vm0JH7p5b1/BINqzZ7qKnYFNOaKCF1yUHFi34HP7SDhGsHcG1osHlr2/ziNcjah9OfD6L
	+mtjXV+LVsZ1jP2pa++wIcPSqxwS5gXayz/psuSXc7OrzeN+4J0Nw1vLZXuRxfrc6T2USJkBMgL
	irCvJgigqexGmjox9IwSaitfePDz+3gVEVskTDrY9t9z4Lu019nxB0GmWs4nnc2FJPgogcXXYM8
	GWRJd9wPj0LzgtPhOz6XudouJDSw86y/gvvA79+RWeQ3MLVI3TuAJQSJ3HMVDIZ0xVou3WA5Sko
	s2jgX7Rkyf7zqpK7z/Dpzjihm08doB4DK5qBvKxkTWzcteh+MdPiN+tIxDni1a8Q0Jp0K3ZZ49v
	Wu8p4g0l8j9esiDsGtYvE+WZPu0yFlSDG6dw+4o=
X-Received: by 2002:a05:6512:3e12:b0:5bf:f87e:3d25 with SMTP id
 2adb3069b0e04-5c54bce314fmr1131847e87.2.1797455796399; Wed, 16 Dec 2026
 13:16:36 -0800 (PST)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216200806.1110049-1-gary@garyguo.net>
In-Reply-To: <20261216200806.1110049-1-gary@garyguo.net>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Wed, 16 Dec 2026 22:16:25 +0100
X-Gm-Features: Aa3M54pCCyeCmmltWjZKkWg09LYS1Vl1zB3PxcbBjyAC8fMncnG54NASgfUBde8
Message-ID: <CANiq72kgBExcPkzZKTmuBFsUWVUpSzpsOsUmer6HmqaOuuvctA@mail.gmail.com>
Subject: Re: [PATCH] rust: doc: fix incorrect rustdoc indentation
To: Gary Guo <gary@garyguo.net>
Cc: Igor Korotin <igor.korotin@linux.dev>, Danilo Krummrich <dakr@kernel.org>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Miguel Ojeda <ojeda@kernel.org>, 
	Boqun Feng <boqun@kernel.org>, =?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	=?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	Bjorn Helgaas <bhelgaas@google.com>, =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Johan Hovold <johan@kernel.org>, Michal Wilczynski <m.wilczynski@samsung.com>, 
	Markus Probst <markus.probst@posteo.de>, rust-for-linux@vger.kernel.org, 
	linux-pci@vger.kernel.org, driver-core@lists.linux.dev, 
	linux-pwm@vger.kernel.org, linux-serial@vger.kernel.org, 
	linux-usb@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 9:08=E2=80=AFPM Gary Guo <gary@garyguo.net> wrote:
>
> I leave this as a single commit as they look like copy-pasted from a
> single place, and trivial enough to be taken via rust tree or
> driver-core tree. I can split this up if people prefer.

Sounds fine -- if no one shouts, I will eventually pick it up.

Thanks!

Cheers,
Miguel
