Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797331094;
	b=HhHAp1v7ida0hnxggcgyClDKJMIvwqE/8O5OroS+kOVlXvBMFT5vIdWbpl1s63R0Y6Tb
	 hE0ShWaL/yFhcnYErMSgmLmjxmYmWf9RGuPERv01oKqGDT4HheU4/Vh/pZVnxljT83nFn
	 wM2hlLV7JOINuH3PqVTbgIcvdq2VI9XCB4vtxfU9B4CQvWEsmfuDhFWnYFNo4YGBDeqf7
	 xcgVs7Gyy4dj6XycdptF3eYQbrIo02X84HvjW9sVMyErTspcrcCsB/zji2D8s0UTkujJ4
	 NszAASiyF8a/DihkTfmLc+meFnRxM1c8vbusx+5z7rQn4JqK9Ku8MOwlxXkvHqVjcHg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331094;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=bpgdX/+V958KxUUXtIaeqOdmHk5TSVBzIuDdrUcbt7k=;
	b=MreZ83GYEO47y+rsuf9VZBQkrpKbi5DH2GdGJB5fNEVwm/Nfiv8jWt9vQ2WX1i/ViT9Z
	 jfmcfqnyxna8i+QzTPwiS7E5ZCCer9V9uyb/I5sgxVOv/5H3o7qqmcthdgDQlerjVHO7A
	 F3nVEF06p1/rFjnfWzjcJWSZ4Mi3XzobbyXjsXI3+ZtqZ60JU/V+kAMOGkS7wewYXnyR2
	 8GikC6A3f9IAnY6U8pLR/kYnOonh+NYHHVkL+Qdwfj/U0SXRyPFiNNPmAiCPQLY+gw9rk
	 QaMU2EcigoFGyE69FYjR0ZzPibX7XPpMk12LixWo2JL2JqlrD/XHfwaGT8IB0Nh04vA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=neay8iBD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 963A7606A31F
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 10:38:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 963A7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=neay8iBD
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8e9316550d7so290553b3a.2
        for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 02:38:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797331093; cv=none;
        d=google.com; s=arc-20260327;
        b=f543vMtbeC97lTv8bGEoW51B8LP1aHKpwWuxixASoWQ1Yd7TshgXYzncJ+CPNhsXgv
         XbZRM/oy+90FqdKFKaZpveN6uMr9V4XA0wUi5WkYavFo48yDdlILiyz5EsGpjB0ASs/a
         kRcyYlCgnfgFJ+/ID2Gq4TbrRbsP+JrhGN07ACuplKchMoVSDpdyWaPUArLUFyjTZLNJ
         51uNhsVOMgOHmfk6pgKaF4/iVdZ0lJI+YgytxmqN6cD7JYUBt2xQ53ZLn8UBChvE6/VR
         5tiDWUFvqkZX7beUaaq1ubqq8R/HHxdM5khdoDgHiVa8z68ALYusgcTOIx9RK/qE2Ahn
         uKrA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=bpgdX/+V958KxUUXtIaeqOdmHk5TSVBzIuDdrUcbt7k=;
        fh=fCJ8oxI99gIOw3wtWDwDNMg3jv7yqZsjHaYZ1m4HR9I=;
        b=eCvDbvPUWu+f3+mjWms0KogMyURTqdWUxLSF31fshB34e2o3V1BmV0hx90Ja7QjKU/
         DKZmQvrMP7NCukNvwdqjYL4hgbwQW7SSxQgg44wfB5ftE+HEB+XNFuE+5Y+w5I7f6XU7
         tVvx6bbhFrU6tJbVN/L1QNfpDnA0GLUVQZSdWifoLNyb0kG3YlkBsLwLseJdU3xrrvWm
         f1Kd/pQYEk7M6G43RFQb5PMg7k4L13KVwtjqBRfJFK4qsl6SAMy9Dua0ONtOt/mFBfkE
         zQ8lR5AqZWmNatgFyKbskcEvdH8yGo5XkpV2lO1utp74yFvuG9lxqg3kFqsRoVaDaR4Q
         +NWQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797331093; x=1797935893; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bpgdX/+V958KxUUXtIaeqOdmHk5TSVBzIuDdrUcbt7k=;
        b=neay8iBDlMzR5Zl18+L8A6D986oQQrx3Z4KG4Xivai/xYZNHfbdviYZeSRJ1flO271
         5WDHqWz8zgOg8CTIODYGXpD70tUWSiU6PJsiorOsN+QhRTpitfw4IelN3w/PB8wSdgEH
         Zbn1FPrfDNA1Sc5whYiVQlJTVrtTAs3Aqcq64=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797331093; x=1797935893;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bpgdX/+V958KxUUXtIaeqOdmHk5TSVBzIuDdrUcbt7k=;
        b=MWLn6SMizTl+eVSPYmOGYH7qEtsdhZgRkA3GQeWWziWi3ozcdGFKR+eHz9Hdx2Z0eP
         HNVgD1C5/h0877uYB1a6IRy0FcIcRwLNsZtNZARjCdfzYBQDhMYmzuNqnGbj0YvOtowG
         0Gr9vtKNIv5ERXvJmlINaaC+V4/CboQtBcuwvUXTUL1wkE7K1e+3nyiKxYTVem7dLasA
         DNyBXcsoCmxbuxa7ktyoue+lAJawiLZF2+cxmqfqnAQWdmJkKeCSSD/IxkKB/+qpsrvT
         pWGCAmdvP+MjoHCyOODDJe7yatyWFw2p1i55cjkN/a6Ce7x5mBu+ML8Ox5bdC07q7NEy
         HnfA==
X-Forwarded-Encrypted: i=1; AL+hErHjoKMohdmbZYnvw3uR1bREOL2yiFwN3a+TZmd6J0cuhXWDmAe+DwfQuT5z2TRKLF6A4zn6pfqwDts=@vger.kernel.org
X-Gm-Message-State: AB4q+uH4g9HCkKB/L4GHTddeSTZnSQ91FeEd+3dcFfRhlrmKgzyQ+OwG
	B8fgDaCHwyEQ9oEoKq8alIsw3bHX31OgcN9I9cbX06o6kmTeoWm2iTdH4y3hbGiBEz2yYT9NiLP
	UvDcJrHZDuBvwTg9lRmw736NBebFUfKQ+3uAOr4YGNvCs46HyiFG9kVPc
X-Gm-Gg: AZFdTZd42u9cLEFIC0RguxPglAGJFJiyIHlTNVQ3eCfQ4q3JYB0eSnj5yKhc4byNNtX
	8ThEWsqisNAdOoi9A1sOsVEV6su8QepZIQDO8lxBGzgK+4JZqGcFc6SMOEVKJ36VCh+fMsWF6aT
	NhIy/bshRqWJ7x39QsjTLbcYD9aEViPsNXTwW3z+2eFEeD5wVSNclM80hDXT4nZbVbMwanoCgfZ
	ZrdNxnj7h4i4TtxxS+nMfWyG5P4g+xz2OKEJqc2cS1uiylKHLGbIk9NC9cbs/SNEN7BBKS7joGj
	LDyizIT+intzg79CmPrQWXf6fwqC7JRomy01DCvTx4USW+Fz9afQVQcAKHK10FAOp/fhtNguOUY
	UEPKTWwCWasWsjOphICrAaYcGHoON6Z/BGPZu5twXwlgj44Np37GUWIhXtyD4zKE9nLABfXrT6L
	teUwa+5gX4FeqH
X-Received: by 2002:a17:90b:3fc3:b0:3a4:6f38:f2a2 with SMTP id
 98e67ed59e1d1-3b8e9fecc0bmr7121309a91.25.1797331092816; Tue, 15 Dec 2026
 02:38:12 -0800 (PST)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215010559.1800104-1-acelan@gmail.com>
In-Reply-To: <20261215010559.1800104-1-acelan@gmail.com>
From: Andrei Kuchynski <akuchynski@chromium.org>
Date: Tue, 15 Dec 2026 11:38:00 +0100
X-Gm-Features: Aa3M54qPX6UdOBJpstoX5lvmtCAuDDIBJ7w4F4dz7X1yYWtkJXdxZHX4sY4eFjw
Message-ID: <CAMMMRMfrS08D52CWEnHATdqawzYJAYjgCtOFuJe8J-9opqoGyg@mail.gmail.com>
Subject: Re: [PATCH v3] usb: typec: ucsi: Fix deadlock between port
 unregistration and DP altmode work
To: "Chia-Lin Kao (AceLan)" <acelan@gmail.com>
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Benson Leung <bleung@chromium.org>, 
	Hsin-Te Yuan <yuanhsinte@chromium.org>, Jacob Riff <jacob@riff.dk>, Johan Hovold <johan@kernel.org>, 
	linux-usb@vger.kernel.org, "Chia-Lin Kao (AceLan)" <acelan.kao@canonical.com>, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 2:06=E2=80=AFAM Chia-Lin Kao (AceLan) <acelan@gmail=
.com> wrote:
>
> From: "Chia-Lin Kao (AceLan)" <acelan.kao@canonical.com>
>
> Since commit 7aa7d4bf9d3f ("usb: typec: ucsi: Fix race condition and
> ordering in port unregistration"), ucsi_unregister_port() holds
> con->lock while it unregisters the partner and its alternate modes.
> Unregistering the DisplayPort partner altmode ends in dp_altmode_remove()=
,
> which does cancel_work_sync(&dp->work).
>
> If dp->work is running at that point, it is waiting in
> ucsi_displayport_enter() -> ucsi_con_mutex_lock(). That helper only gives
> up when the connector reports disconnected. With a monitor still
> attached the connector stays connected, so the work spins on
> mutex_trylock()/msleep(20) forever and cancel_work_sync() never returns:
>
>   INFO: task kworker/u98:3:351 blocked for more than 368 seconds.
>   Workqueue: events_dfl_long ucsi_init_work [typec_ucsi]
>    cancel_work_sync
>    dp_altmode_remove
>    device_release_driver
>    device_del
>    typec_unregister_altmode
>    ucsi_unregister_altmodes
>    ucsi_unregister_partner
>    ucsi_unregister_port
>    ucsi_init
>    ucsi_init_work
>
> The altmode work itself does not show up in the hung task report
> because the trylock/msleep loop keeps scheduling.
>
> This is hit when ucsi_init() fails after the ports were registered (for
> example on a PPM command timeout) with a DP sink connected. The stuck
> worker also holds the device lock, so a later poweroff hangs in
> device_shutdown().
>
> Clear the cached UCSI_CONSTAT_CONNECTED bit in ucsi_unregister_port()
> before tearing down the partner, so ucsi_con_mutex_lock() sees the
> connector as disconnected, the altmode work bails out and
> cancel_work_sync() can complete.
>
> Fixes: 7aa7d4bf9d3f ("usb: typec: ucsi: Fix race condition and ordering i=
n port unregistration")
> Suggested-by: Andrei Kuchynski <akuchynski@chromium.org>
> Cc: stable@vger.kernel.org
> Signed-off-by: Chia-Lin Kao (AceLan) <acelan.kao@canonical.com>

Reviewed-by: Andrei Kuchynski <akuchynski@chromium.org>

> ---
> v3: Removed the comment from the code, since the commit message is detail=
ed enough.
> v2: Drop the new 'unregistering' flag; clear the cached
>     UCSI_CONSTAT_CONNECTED bit in ucsi_unregister_port() instead,
>     as suggested by Andrei Kuchynski.
> ---
>  drivers/usb/typec/ucsi/ucsi.c | 1 +
>  1 file changed, 1 insertion(+)
>
> diff --git a/drivers/usb/typec/ucsi/ucsi.c b/drivers/usb/typec/ucsi/ucsi.=
c
> index e117bd7a1e61..ba5aff80276c 100644
> --- a/drivers/usb/typec/ucsi/ucsi.c
> +++ b/drivers/usb/typec/ucsi/ucsi.c
> @@ -2031,6 +2031,7 @@ static void ucsi_unregister_port(struct ucsi_connec=
tor *con)
>
>         if (con->wq) {
>                 mutex_lock(&con->lock);
> +               clear_bit(UCSI_CONSTAT_CONNECTED.offset, con->status);
>                 ucsi_unregister_partner(con);
>                 /*
>                  * queue delayed items immediately so they can execute
> --
> 2.53.0
>
