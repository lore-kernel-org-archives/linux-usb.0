Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797011615;
	b=Rtjh2Wj5I8Zhmmkuog5v2fw32H/JpZNcPB+6+D9dhMmqN/qvmX0y5TBsJG8eoP812JHq
	 OlTLOgPJ6SpgJN3oWzXjqN6I3kMj03hL2JhVW0JGfzeYrInZIsKx1rCcLFcVa00dWW7Qt
	 01rePwvnpLyzSNDlfmbQ/IpzVEnS1PKk1aRNQ0YWehadFlvyG+bpq4IAHsGpJz0TvTZFp
	 AWaqbUtYG4knzItzeye9PpN6BFR8GYWuxOQ1GnLNeu/7kUOiUbn8ll1RDkNJWDbF/couO
	 o4usyuU9LqWAd+UvHznrybDySajknDIgRtHDNIGD6aRm8WnpQ2ol3GnnOWOkJCWOJxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797011615;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=BdaHF+/Updz/kfOYidVt0uFvERsXu7aJ5x/jYJfj/kY=;
	b=1Q7MQFT4Po8Bgl/z8p7QVIHKEJyJfxraOawk1edV/0qgt7Jgc5vZV02jew27OhzbYBT1
	 lz6AEJ5pdEMe5n9FaTKPoO6r6A2ZaHJnDj2pXbLOwVY3l6JUGCQR/prWKgkC7k78BL2jm
	 fReJWZ3Th4Ht3CVRyjsfaqZizpVOZ512Dw2S/HW/UQk3VCPff18fRhLaqWBPBTnGpdRGK
	 YlzHwWs2Tz0RLcG3rI5RsZ1MIeXu6aVIoWVNviTaITiClr+hqeMZpo006FZNR31yw/BA0
	 MklczMbked4FYvAHMD2FofTxGU6pMV40yNA1v5EpUP6E8xaBgbVkI5w4TyZOV1uu4yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=chromium.org;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cDPnfvj0;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 868C9606A31A
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 17:53:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 868C9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cDPnfvj0
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8c4cc85a315so744838b3a.0
        for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 09:53:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797011615; x=1797616415; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=BdaHF+/Updz/kfOYidVt0uFvERsXu7aJ5x/jYJfj/kY=;
        b=cDPnfvj0H3urhjwjx1qNJQX+GuD9DoFRKGy86DM3p5KJnaeMqyS+E2Seo2ryEkzi6d
         x8hmjsgFjlAu6ayt3hs86I81Da5ZAK07wex2zBidKTEUI7RVhGDHR8JtZm7tPCoqyM9M
         jG/11ZXSpCLMqhqwpncD+ybDUvqiDu3xk1iOnNNJidnPSTM9bci0C6NqhiMQRG4RRRiE
         IDsgMxxXqgcYFgjHhcjT8CbfEd/LqwdJ1jGO8dEC5NbPcBIdS1ZeHXAi66Ywhv+NGjFg
         UrvJw77Nb4xwcAk7PG0VMbaq07Fda7MmdFd2BneD9bI5nX0c6EQi96bcqlpCn2sfYlKH
         +ckw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797011615; x=1797616415;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BdaHF+/Updz/kfOYidVt0uFvERsXu7aJ5x/jYJfj/kY=;
        b=nTLXM3HIjtmZpSlJOfO+6pM+RXS51A3PzCosPK65n8JBad/60kWkIDatvVBQlaSyrE
         zya82fKyCqUjrh+ZYpiZAk8ctb9l4XxJUmsE4vEz7ui/1aAT7xL6gguxbfTItFG4khWq
         Pm3ZmYwKjhI30fdaUH5QK5CYNbKCBX3IeVUvKcjrEyUN6yWHxsqDdUEDPm3gi4bXZGMa
         JKddid5UH5UvHMaqXaR9x7HAqaeuS5uG1xDvC9KbRNhp1Gf12hNJhAltgasgDEMRGgLx
         c7lQvE4xG3KNMJPnc0kqF4MAocjs8F1xvQt1vxrKT1AjDb4T6hQUoOUjqZh+9SNvyPGH
         KfAw==
X-Forwarded-Encrypted: i=1; AL+hErEUvRZM4j1I8Wyy/rTHkjX8zArejO6gH6wHB6xso85XRoliSsT4rDNnfIDH8AIkgVZNyFmjbm1rvS0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEwMvqLCiO7K7xKE+XS+Omou4MTxTRH2B0/WS3hbIsAZW6Vv1VF
	sIJenX63/8fQqO3pnMCFB1aMhRhAY1hXN3ISCYhhJXN2TssPIOlvq0NVkrl/Z+LX/Q==
X-Gm-Gg: AZFdTZfncey3nsf5GGotbNmfaDA9BxOMNlnJW1iELMrvb+zd7AkCA5bKIF6IaM8RF7V
	QCNQdAXDNsyCn1tCU9dO9NTRVUXjaVzGZANOU1rbXN+4fVh+Jqz8E/Mzb4DxCByDqY/QqAiKsgY
	CeShp4Z+bjh0hqU1fjk8Cud0N2RnTQLCxjM3mbFZe9LVy0Se8aUfTrD4FbHMRdYXa9EFE41Men1
	nJJELQdtqiPVQMlxp4mOXz4JUtB+8JFvRukpMPChYkI22NMXJLL9xsa8EuMiDN9FL73zZ6YhkpZ
	29GYJVzWsy584GlTjJUMIvKXVGPKM1+HQIvAXKb1c+gLr6uTlJ72j14209w3+ylcbcHUQ6VqOie
	LyQ6LUGUO6afewpGDCJrI1cHQGaj3duFbT7fwaB35khZC6bRFE7W3j/JqYfqZpNBHKkD2m5kQXX
	z5G7kY+8WODBm2GTYij+vg9Ed2MMmhKVorBPah86wZEhA73A1WEM8zbH81ZcIL0HeQ4lk5ivBpQ
	nTXXWGNhec06+QgbNdcuahD4eiJ3kLO0BmTaAiu0OTaOrwE1cqyQAC8Toc66oIH/rXhGQvN07Wf
	4GDDUlQs4mIyJJysq//LgYc4JJ7prxUrk/46zOQ6lvKKA2TG3oojA8d7wAN/ufH4Sj8nGr15R/v
	xDAcZg6jIbO0Dd2GwLAfhCggbGJx9v9XB6pSuiDNPpciupGiI2B3My03///cjr0KEM1SrZRhgBI
	nh7wzH/eC+/Th13wRC3w37mWa4XSnJ0/+QmQ==
X-Received: by 2002:a17:90b:3809:b0:3b3:bd07:6646 with SMTP id 98e67ed59e1d1-3b8ba807749mr2822406a91.52.1797011614120;
        Fri, 11 Dec 2026 09:53:34 -0800 (PST)
Received: from google.com (196.126.197.35.bc.googleusercontent.com. [35.197.126.196])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf34407csm4653932a91.4.2026.12.11.09.53.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 09:53:32 -0800 (PST)
Sender: Benson Leung <bleung@google.com>
Date: Fri, 11 Dec 2026 09:53:29 -0800
From: Benson Leung <bleung@chromium.org>
To: luob87709@gmail.com
Cc: Abhishek Pandit-Subedi <abhishekpandit@chromium.org>,
	Jameson Thies <jthies@google.com>,
	Andrei Kuchynski <akuchynski@chromium.org>,
	Tzung-Bi Shih <tzungbi@kernel.org>, chrome-platform@lists.linux.dev,
	linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2] platform/chrome: cros_typec_altmode: drop lock before
 typec_altmode_vdm()
Message-ID: <axw4mGoYOKrZbKGq@google.com>
References: <20261209050231.387-1-luob87709@gmail.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="Xrm8Zne/F/mAZEfk"
Content-Disposition: inline
In-Reply-To: <20261209050231.387-1-luob87709@gmail.com>

--Xrm8Zne/F/mAZEfk
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi Bin,

On Wed, Dec 09, 2026 at 01:02:31PM +0800, Bin Luo via B4 Relay wrote:
> From: Bin Luo <luob87709@gmail.com>
>=20
> cros_typec_altmode_work() holds &data->lock across typec_altmode_vdm(),
> which invokes the partner altmode driver's .vdm() callback (e.g.
> dp_altmode_vdm()) and acquires &dp->lock. Meanwhile, dp_altmode_work()
> holds &dp->lock when sending a VDM via dp_altmode_configure_vdm() ->
> typec_altmode_vdm() -> cros_typec_altmode_vdm(), which acquires
> &adata->lock.
>=20
> This creates an ABBA lock inversion between &adata->lock and &dp->lock,
> caught by lockdep in QEMU KVM KUnit testing with typec_displayport bound:
>=20
>   WARNING: possible circular locking dependency detected
>   kworker/3:2/60 is trying to acquire lock:
>   ffff88800a577cf8 (&adata->lock){+.+.}-{4:4}, at: cros_typec_altmode_vdm=
+0x2cb/0x650
>   but task is already holding lock:
>   ffff88800a5774b8 (&dp->lock){+.+.}-{4:4}, at: dp_altmode_work+0x96/0x7e0
>   -> #1 (&dp->lock):
>          dp_altmode_vdm+0x64/0x5b0
>          cros_typec_altmode_work+0xd4/0x270
>   -> #0 (&adata->lock):
>          cros_typec_altmode_vdm+0x2cb/0x650
>          dp_altmode_configure_vdm+0x144/0x1f0
>          dp_altmode_work+0x60e/0x7e0
>=20
> Snapshot header, vdo_size, and up to VDO_MAX_OBJECTS VDO words (when
> vdo_data is non-NULL and vdo_size > 1) into a local stack array under
> &data->lock, clear the fields, and unlock &data->lock before calling
> typec_altmode_vdm().
>=20
> Fixes: dbb3fc0ffa95 ("platform/chrome: cros_ec_typec: Displayport support=
")
> Cc: stable@vger.kernel.org
> Signed-off-by: Bin Luo <luob87709@gmail.com>

Reviewed-by: Benson Leung <bleung@chromium.org>
=20

--Xrm8Zne/F/mAZEfk
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQQCtZK6p/AktxXfkOlzbaomhzOwwgUCaxw4mQAKCRBzbaomhzOw
wt1dAPkBctD5Qhxp6UojID+/M3vEGGzJoWGlmhhD4yikcOaSsQEAp0Y+XETFtGtX
K/wGrb09HthgywDziHN1J+IYaLsi2ws=
=uYXN
-----END PGP SIGNATURE-----

--Xrm8Zne/F/mAZEfk--
