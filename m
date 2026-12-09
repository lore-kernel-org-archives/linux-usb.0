Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796781340;
	b=kPBiknyoLk+pxjdc9nRabGd2SKianmLYz9JO3UV6WOPhjGd30g8gnFvb/Cqqn24I8sUI
	 u3Pf+Oif7r4g16nHcub87l/jUvPdX6FMPF+CCdRN+pLHNxb7BTGQlsXDixK/DW2uBmHvD
	 o+VMjrOqifY7ZaEOqfi9E5lyD8jw1lBNRbzYcDxvWYdF3fil+cYzQYAecJ8xK0tXByA3b
	 jzFpdotPiedGPvNs/aS2reiy7JDdTM+aovIjTNVWDLH+aC4IiUjTMrdMxrXraBONJvlVY
	 17L52qsF6mDlJST8iiu/+XsqZYJs/YQG40AgY1+TGNzbdyIAQrlOW6H17l0ojkp6LmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796781340;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=dggz4WnMrAQ6oSjE30Iyi4BWiG4DPpzq27x9o+cv/lQ=;
	b=moT79vNqj6bp0/4bV0RQ5tXSnXMBEh4Kz7DRS7ciuRQKFX42Vt0639HgQ3TTiYlHRXTl
	 6rD/RgQFjf8mPg5tmeekWJOWrt8VxUArJ8GHOWfi0n1ft0GwqJfvXM2iv3hOy9q1vdgt+
	 DZZLXWKHYoVTHzpOfMrCf7FveWBsWvBFN3Tn6x2QKR3w//JN7+OCl62/q7Ayc+LEpzK9q
	 GQKP64Q0COjVEUsT9YtKReI2yCdLdJCN4WEjFnrujyBS0M0XjQrTa6Eo4woRT0rPg0Be0
	 5H3aoUVCLYFAvAFRt1bls39MPs/hBqyMuXgZV6Y4zBZ33NiNJKgoRQsQG1l5We7ibww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KVfCZ8FL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EBBD606A31D
	for <linux-usb@vger.kernel.org>; Wed,  9 Dec 2026 01:55:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KVfCZ8FL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0BDA31F0092B;
	Wed,  9 Dec 2026 01:55:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796781340;
	bh=dggz4WnMrAQ6oSjE30Iyi4BWiG4DPpzq27x9o+cv/lQ=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=KVfCZ8FLmLofiSh4STLcjdD4GetPALR4B8PnuliMlWMq3oy5CLGO95TRDgkvslJPD
	 S146iMQMtzKmdEaowMYZtN5ncYjTXxIGZ36sAJpoQAu0/5lZIEKEGgbLVyYPlb2k3G
	 H7ieV/m4YWaET3d9o2lryi8qThJ5cJyUUtna2wl8BZp3LAH3G1OXttzw7+K/kw4cUi
	 fRAn2I2w7jdSDxCwJ5aHKYCa9Z6Epqs60nL1XmF0u2L7KeideivU+jRv+pBhIU6P9F
	 3VtO5v3eQoh9rTU3/izZtbn8wWyoCowtGYQ0SV3enQYAFHs730dsaDrL+Dpoq9nd+b
	 NJl0dw5qEqu0A==
Message-ID: <sashiko-outbox-257818@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 1/1] usb: typec: ucsi: acpi: fix use-after-free on
 remove
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?SXbDoW4gRXplcXVpZWwgUm9kcmlndWV6?= <ivanrwcm25@gmail.com>, linux-usb@vger.kernel.org
In-Reply-To: <20261209014542.1358377-2-ivanrwcm25@gmail.com>
References: <20261209014542.1358377-1-ivanrwcm25@gmail.com>
 <20261209014542.1358377-2-ivanrwcm25@gmail.com>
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
Date: Wed, 09 Dec 2026 01:55:39 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] usb: typec: ucsi: acpi: Fixes tag cites f56de278e8ec instead of
  8243edf44152
--

commit bc11789f532748f56b70802d731d58966c297dca
Author: Iv=C3=A1n Ezequiel Rodriguez <ivanrwcm25@gmail.com>

> usb: typec: ucsi: acpi: fix use-after-free on remove
>
> ucsi_acpi_remove() frees the UCSI instance before the ACPI notify
> handler is gone, so a late notify uses freed memory. Removing the
> handler first does not work: ucsi_unregister() waits for command
> completions that only the handler signals.
>
> ucsi->ntfy cannot gate that. ucsi_unregister() waits for ucsi_init()
> via cancel_delayed_work_sync(), and ucsi_init() assigns ucsi->ntfy
> before the wait returns, so a cleared connector-change bit comes
> back. quiescing is private to this driver. init does not write it.
>
> remove() sets the flag under notify_lock and drops the lock before
> ucsi_unregister(). The handler stays up: completions still run, and
> the connector number is masked off so ucsi_connector_change() is not
> reached. The handler is removed next, which flushes kacpi_notify_wq,
> and only then is the instance destroyed.
>
> notify_lock publishes the flag to a handler already running. Holding
> it across ucsi_unregister() deadlocks: that wait is completed by the
> handler.
>
> Fixes: f56de278e8ec ("usb: typec: ucsi: acpi: Move to the new API")
> Cc: stable@vger.kernel.org
> Reported-by: Fan Wu <fanwu01@zju.edu.cn>
> Link: https://lore.kernel.org/all/20260718021142.3146566-1-fanwu01@zju.ed=
u.cn/
> Signed-off-by: Iv=C3=A1n Ezequiel Rodriguez <ivanrwcm25@gmail.com>

[Severity: Low]
Should the Fixes tag cite 8243edf44152 ("usb: typec: ucsi: Add ACPI driver")
instead of f56de278e8ec ("usb: typec: ucsi: acpi: Move to the new API")?

Commit 8243edf44152 ("usb: typec: ucsi: Add ACPI driver") already called
ucsi_unregister_ppm(), which freed ucsi and ucsi->connector, before
acpi_remove_notify_handler(), while ucsi_acpi_notify() passed ua->ucsi to
ucsi_notify().  Commit f56de278e8ec ("usb: typec: ucsi: acpi: Move to the
new API") only preserved that teardown order:

  Fixes: 8243edf44152 ("usb: typec: ucsi: Add ACPI driver")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209014542.1358=
377-1-ivanrwcm25@gmail.com?part=3D1
