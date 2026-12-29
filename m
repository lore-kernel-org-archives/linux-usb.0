Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798539711;
	b=XFOLaZ2dAXe3YN/viNU6vp5DjROEASFAYmFMNZ8nvY9ImurGytj/ueHAFmHJnj0wgYkN
	 E8bedHSDsv3SudgXrm7sBzyIm5Zei8spkr7YLz2IRO/qpenanxAey5ywruKHmijhnhU4a
	 kyA9aZ06R2+PBxlz5cyTwV2u9UdlkIO5Rj9rU00tCAR5F6IJNvRmDhJXsYQcGwXFrNXlM
	 /QEPZLt5TW+qBa8CwyV7pmwBxQVeI/o37eleW6bx+o8S1MqLTiSGUkASAGTE0Z7a7rDCI
	 GAgG7sev3bMy2elQjyyYbxd5KBEY9W1W/xCteIob19LchFSCz6Cs5BIwgktCviet3tA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798539711;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=lmLRJONbmGeKsRGvLrfZIOWOhNEMXXstO9uoqhGpASQ=;
	b=M77u2t4b7hfnC21IqK77fx/eljrr3cF/8OYtkoA/PMhFatEV2xaXAt+v5BpgUxw2OFqV
	 ArGGX0dv9YS69hgpMYRxq0hBr7hxV79JEJHBep2GSwf4YXRWXxMpFi9ie/nAagav0Bsw1
	 TKrFgRr+Rq3P7fPYeKDZXXKLUkvzQc6ZuAg8J3qAQHZOfDgdrjB3XfirWm/oX5oVw0ifb
	 /ULuKUtMua0Fi+qrOrX4L4ayE8qZFqJVnSi3aB2NIcZh6NZHBdKFXdrnqA3r/VZd4uMB6
	 Dj6LGf1txyIn6iREN+Lbm+GQY3vJYZX5VKB6LwalfQD1lpnr0F5+TtALq1lQuvpu/WQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YwEfdeBC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94A68606A31F
	for <linux-usb@vger.kernel.org>; Tue, 29 Dec 2026 10:21:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YwEfdeBC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 299601F000D9;
	Tue, 29 Dec 2026 10:21:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798539711;
	bh=lmLRJONbmGeKsRGvLrfZIOWOhNEMXXstO9uoqhGpASQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YwEfdeBC1/jiDD270Wz9BPUDuuYFmF3WWQbRVCaDUXQcRV78o84M+TgNOJjfaOtV4
	 IiXbCH/FBdzmx1XQRl0W7douAtozcqj27XX+k6Cl+juuSExCyf+6mJBkCZ91meTmOP
	 tx20JP+c17t2wrj9pjzycHVjPBowKx1UfP0bsFpOTljpjfDFoMfrIlAeU/lV2jwhPL
	 6EiVQTAcRkzLshlwSCSVFhTmbnL9Jm+icVahFKZMAptgAOjXZba65DnpYYfObV3VDD
	 uqI5ap8br9wXFn6BVo6PYAyYOZsl1cqF7X7XBDTRyIX/x8gEpkcdmYtFZn14Qpg4Lb
	 ZUq5c8pd8TxGQ==
Message-ID: <sashiko-outbox-291346@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: xhci: dbc: remove sysfs groups before stopping DbC
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yuansheng Yang" <0xbeac@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261229100907.2935134-1-0xbeac@gmail.com>
References: <20261229100907.2935134-1-0xbeac@gmail.com>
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
Date: Tue, 29 Dec 2026 10:21:50 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] usb: xhci: dbc: unlocked read of dbc->state in
  dbc_poll_interval_ms_store()
--

commit 6935ceebf3f9f9da9c91775754744178cb0eb239
Author: Yuansheng Yang <0xbeac@gmail.com>

usb: xhci: dbc: remove sysfs groups before stopping DbC

This commit removes the DbC sysfs attribute groups before stopping DbC in
xhci_dbc_remove(), and serializes dbc_poll_interval_ms_store() with
dbc->enable_mutex so it only schedules dbc->event_work when DbC is not
disabled.

> diff --git a/drivers/usb/host/xhci-dbgcap.c b/drivers/usb/host/xhci-dbgca=
p.c
> index 60ab1cb9a1828..a54aedbc9108b 100644
> --- a/drivers/usb/host/xhci-dbgcap.c
> +++ b/drivers/usb/host/xhci-dbgcap.c
> @@ -1484,9 +1484,11 @@ static ssize_t dbc_poll_interval_ms_store(struct d=
evice *dev,
>  	xhci =3D hcd_to_xhci(dev_get_drvdata(dev));
>  	dbc =3D xhci->dbc;
> =20
> +	mutex_lock(&dbc->enable_mutex);
>  	dbc->poll_interval =3D value;
> -
> -	mod_delayed_work(system_percpu_wq, &dbc->event_work, 0);
> +	if (dbc->state !=3D DS_DISABLED)
> +		mod_delayed_work(system_percpu_wq, &dbc->event_work, 0);
> +	mutex_unlock(&dbc->enable_mutex);
> =20
>  	return size;
>  }

[Severity: Low]
Can this plain read of dbc->state race with xhci_dbc_handle_events()?

dbc_poll_interval_ms_store() holds only dbc->enable_mutex, while
xhci_dbc_handle_events() -> xhci_dbc_do_handle_events() ->
xhci_dbc_set_state() writes dbc->state under dbc->lock without taking
dbc->enable_mutex.

Transitions into and out of DS_DISABLED are serialized by dbc->enable_mutex,
so this does not misread the disabled state, but it creates an unmarked data
race that triggers KCSAN when DbC changes between enabled states.  Reading
dbc->state under dbc->lock would avoid the race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229100907.2935=
134-1-0xbeac@gmail.com?part=3D1
