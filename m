Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797848705;
	b=n8frq9i0dKnnyQ+42yJgcy292iuVmBldnFOyMOuHGst3z/mQEHVzESVDw5j4DcNj51uH
	 J362KPxeulGhqcLzay7K8q+s3qxSaCQb9YzBxjEsrgTpNYe9xu+B2yLt+7E6FYgKZP1fk
	 gNQJdliOh4d7IE5ACIOCPRSNKTRNSvbImbZ6aW4mYaYWRnTAXEzu4C1HnP7y4qrR7Nowt
	 hHlB9Hkr1BOeJjoBhl9D47f8XKFI0riQc1OyK4d8N6iyU32XvGl/jbhfvThLIr6hSJEPc
	 Mg3//T41pI9QN2iBeK4gUoKHbTZ+zE0mMqxdw5BSz+sVV+yXNZlch5ZdeMB8jhIiokQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797848705;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=SoPkopeKwOVgLBXx8TEyEi5jNVqGNFq8XMJh4ekmXAM=;
	b=hl2d415XTTwI3Wt/xACapYJBJd0SrlZDBoQfm7HeocHSnbadc9X+IRLWrilxT/kO6fhC
	 EK55kVZGB6sRO/zH/NQlI+so2UiliXtcZb/ltD2uQU8Dg4SYEWDIXLv9SK5h3FvtDb9qg
	 fcYQ6ex8TOR+e2iwwPiwJhBLgf8+ONwLbXBXZlXZWx3nsBm19WjamvMSh2yRmeGXdSSK8
	 njj3KpLaEvyj6ibXwdRCBlCH60M70wtRhFaxQyvwVCSw+uZO2lzBqCHZVv5Ep4QEi6UYb
	 dDTly1h+2ES2RBpVrcHmI37JcqlCDLQv9LoK5BM/Q62jvVlOB1kxnTgXBpiGiR/W2fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UzMsg4Rv;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80F51606A332
	for <linux-usb@vger.kernel.org>; Mon, 21 Dec 2026 10:25:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80F51606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UzMsg4Rv
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4efce28383aso574874f8f.1
        for <linux-usb@vger.kernel.org>; Mon, 21 Dec 2026 02:25:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797848704; x=1798453504; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SoPkopeKwOVgLBXx8TEyEi5jNVqGNFq8XMJh4ekmXAM=;
        b=UzMsg4RvSb8zurLs9Dz2ExxBwPIHYlB8IUwDKcvhfJ0g/dHmruoG8zmZV9TvARXpRN
         Je8DK519vQ8lmp7u3bmuO8y5VljlLlHUYrTpU5lCoIAmTAQ6d9IrXuPY6k9GG8P2Ts6P
         I4Y9z8DPIJUXX44DLY+zSpoQChRHJg2FsDdfeBUSkU61Ixf+B9HvPhpsW7FKMlkR0AXH
         I37m3JiZqrdO0TcQq7Hb02mG2SlOFJ2B7nbLidrdoa99Ic2VIobnwZyOMWGW7NoIr+Hz
         kSlR6hz0XiyexM5mBQEuRddEjkCrF531I9tjTg+EZhwyL0AgBd4x/YvshgG2p2Gn1Y0b
         ls/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797848704; x=1798453504;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SoPkopeKwOVgLBXx8TEyEi5jNVqGNFq8XMJh4ekmXAM=;
        b=WwCbbtA0I+uTYXHw8BiL24XB1AkvfoYd844vzeTQHQVxPXL79TNpmom2JWemvlVisT
         rZZgYGUEbcpk1ZaD6dgG/prFogYB8uXfXTF6+Y6Q079ghhemx0R8eWd/k4oeCuSjLAoL
         i9kdjc6lTLFXQDhlODIENXiDO8s70JC5MD3b/ZD+0PSyiGsN69IrJcJbtked2MpfbUsF
         YQNE94POiSNdJkq+gd9nUKgBhNJC4BcykTjE56cwU/BmD+JMMZBtOc0K83RkthiN0GOZ
         WnZUvR9FzT6yO+EmWybb25fRoYTDjYlKnpZWgKiTQed+NSvHrSeC32YPFb34fuUWglrg
         vlQQ==
X-Forwarded-Encrypted: i=1; AL+hErEFxIme6rgrs/gpJG4QGDEpB5xY4F1KB6bW5Qzu5gBEXWt4ytpqvAUjAuz/gJ2DBqDRVQ1SUBM/vsU=@vger.kernel.org
X-Gm-Message-State: AB4q+uH9SXE8yiMHQHfg2p6Cb2fDoaB4n53B263S+/dendRgia9hyTDi
	fTHgagVe1B7ObfGuAaiQNnPlJU9cZ41xrAic/Fwm17Ep+3kdHcoPVVZR
X-Gm-Gg: AZFdTZf2VY0ovHOeKjaYNg4ggmmlDhhLoRKxNy261TP7147s0lm4rPk6McBcNK3QJX7
	7bPSCU2XsH4By24M6okrolIas0e638cjUn+346ZQ5CPQOdT9/ON13FwuUeWMvVQAz99FUCrhDGK
	tdMMp+98CEv5vcBYDVW3FfF1mBLjpSZ6Aw93gsSZJogZ+t0qsycZFaGHCEMfo3gU2sPk3QUNQ4v
	W8ckifku6NCpCjEap6GHfoT9PYEOm74+/Sy+Q9Y+NuXpbhW+muSFsffcFqk+GCsQPtVxjQ8n/gO
	wY/amZUAeUcqiBmUY5pUadT9CR+hTriwVRQqm1ECGRevTQZEXhHXyp2Ov2r2Nxc4VEJThDLGz6j
	nR6OROI+kAsOzOWzbcYysR+mqD7w6cuJffaTTMn83LkuWylYiPZZn7ezuIKOFnqgcYvHUFTwJJA
	CwJfqZzEOhdUy0AORiNgzBqI0czVlUPz3AqFFpPoNuSy3CCvQu1u2SfqoB3+PI1K/cGVD8e94jL
	mt4TEUc26ZQCoCyJeU715RJ0I0yq06keeQ5cSSABtKXHpn/PqwzZh6vk+E5MFHoWl5UOQmMiLuX
	RlGT4hfLpD5KShXhEEvJ/PgIf9wP46KBclyQOjeDD2GEbcGUxSzkdDx0B9LCcA==
X-Received: by 2002:a5d:424b:0:b0:4e4:64f9:46d6 with SMTP id ffacd0b85a97d-4eee26700dcmr9097318f8f.49.1797848703694;
        Mon, 21 Dec 2026 02:25:03 -0800 (PST)
Received: from foxbook (bfi158.neoplus.adsl.tpnet.pl. [83.28.46.158])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee19e0307sm15752985f8f.43.2026.12.21.02.25.02
        (version=TLS1_2 cipher=AES128-SHA bits=128/128);
        Mon, 21 Dec 2026 02:25:03 -0800 (PST)
Date: Mon, 21 Dec 2026 11:25:11 +0100
From: Michal Pecio <michal.pecio@gmail.com>
To: =?UTF-8?B?VG9tw6HFoSBQcm9jaMOhemth?= <tomas.prochazka1884@seznam.cz>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Alan Stern
 <stern@rowland.harvard.edu>, Nikhil Solanke <nikhilsolanke5@gmail.com>,
 Ishaan Dandekar <ishaan.dandekar@gmail.com>, Jonathan Corbet
 <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, linux-usb@vger.kernel.org,
 linux-doc@vger.kernel.org
Subject: Re: [PATCH 0/2] USB: read strings before config descriptors for
 ShanWan pads
Message-ID: <20261221112511.3c2bf8bd.michal.pecio@gmail.com>
In-Reply-To: <20261221005318.58993-1-tomas.prochazka1884@seznam.cz>
References: <20261220204331.6228ee1e.michal.pecio@gmail.com>
	<20261221005318.58993-1-tomas.prochazka1884@seznam.cz>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Mon, 21 Dec 2026 01:53:18 +0100, Tom=C3=A1=C5=A1 Proch=C3=A1zka wrote:
> On Sun, Dec 20, 2026 at 08:43 PM +0100, Michal Pecio wrote:
> > Honestly, I wonder if it wouldn't be more productive to do the thing
> > that Windows does, i.e. re-read descriptors before SET_CONFIGURATION.
> > Seems to have more chance of being useful for other devices, similarly
> > to how we made the quirky GET_CONFIGURATION length 255 and not 9.
>=20
> Yeah actually, I think that's better than my reordering.
>=20
> I have a v2 that I'll send out in a couple of days that adds
> USB_QUIRK_REREAD_DESCRIPTORS instead: after the strings,
> usb_enumerate_device() reads the device descriptor, then the first 9
> bytes of the configuration descriptor and then the full one, in the
> same order as Windows, and discards the results.

Windows reads 255, not 9, and then everything, only if it exceeds 255.

Regards,
Michal
