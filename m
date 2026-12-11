Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797002286;
	b=rvMWDy+fC3RnnxuEsY63aNJYmJBgvjsrGozCtFEJMOxRLHAqbOCf16z2jjyHCV3Eb/5U
	 j1kT4+yzvBLxzrREPWOtkS92qBAkwA5WDfJz6khV+sIexTa1Rc2BFiOx+TiEXWo9+4nvA
	 DDkaQSTNYN0gISmyaqUjXjmbAokFvCi5K4Si3oFQG+Vs+QIAE3OUut5MklSA6ffOn1i54
	 NGPfiunnL911w0kRQU6eZZz5FozhXmlMhCRFyIjnNCSdogKJLDairyBH8HLZo4jkaTDNk
	 ZSzYArlDgBZQ5yTVKnFckZImPMCiNqJ0JKuiMqlNVO+yuu5GVW3eu1B0uvjtxPg8Leg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002286;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IVJlENzHE/jBzPPYX/10GaKOn9y3djdlrprBNQEwXa0=;
	b=bM7dkBqTT5HzVvCO4lOlBpM38mLGJf7TrX9vjEm3jEZ2xfRxzHMCtiwvtRbvT9zipmM3
	 NtSKYIhJsSmXTFeVSy99uSB9Z40V36PzddTzjpm4vlHE1npKSD2vEJOsT1TE8n84Qp7WM
	 DCKrVEWZyO09FN+sdBGQ1rWTHrJhMKj2bp6GO/T84WSbWuufYB8B9FZdQKrKT0fEmXykh
	 CiAYjlXF8S0VDRAb5ogyC5dGwFxakQtXPqaqVDzeB/chbaILZ92qfRa++vtuW1yWwzVGQ
	 QArlcw1f9CZI+qqNu7vM3evwDsW8J2O/DJE0P2LQoue8h4MEcXx4AuIIFfpXhEyh8aA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c6Ifs68F;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEBF1606A31A
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 15:18:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c6Ifs68F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 55B031F01562;
	Fri, 11 Dec 2026 15:18:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797002286;
	bh=IVJlENzHE/jBzPPYX/10GaKOn9y3djdlrprBNQEwXa0=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=c6Ifs68FCNBcZblqqUdn5iMiDEWSlR3KLPVP3tqS15Ydlii1GvrsG4B7CyH430488
	 4lTo75wAC3VipLKQXl8UhIKLScaS9XSpdz9CHguDSHNKz+mHSYExkohZqSJNzVWsoR
	 Bo3SaV3t7ut6BAUdTnOaQa8y0FJbqWYXqKiXHhTHgw5Imtvd/Y9E3iK612Nk6Olvjr
	 Y1fuOUfPOFDYj1vFXPLTFIcQW4HZNxmctPlqoPB5mVL9UdHzzpeTW5SG6pR8hXcVz/
	 bIynsDC5yIO8ONDDBD2oM9I4/H5+kzfyasdoGy2I4pH4qS0VK+7uNIH3A2GX+6N6Om
	 Yd8zFXW1Q3IEA==
Message-ID: <sashiko-outbox-263804@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 1/1] usb: typec: ucsi: acpi: fix use-after-free on
 remove
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?SXbDoW4gRXplcXVpZWwgUm9kcmlndWV6?= <ivanrwcm25@gmail.com>, linux-usb@vger.kernel.org
In-Reply-To: <20261211150705.2915536-2-ivanrwcm25@gmail.com>
References: <20261209021812.1453332-1-ivanrwcm25@gmail.com>
 <20261211150705.2915536-1-ivanrwcm25@gmail.com>
 <20261211150705.2915536-2-ivanrwcm25@gmail.com>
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
Date: Fri, 11 Dec 2026 15:18:05 +0000

> ucsi_acpi_remove() frees the UCSI instance before the ACPI notify
> handler is gone, so a late notify uses freed memory. Removing the
> handler first does not work: ucsi_unregister() waits for command
> completions that only the handler signals.
>=20
> ucsi->ntfy cannot gate that. ucsi_unregister() waits for ucsi_init()
> via cancel_delayed_work_sync(), and ucsi_init() assigns ucsi->ntfy
> before the wait returns, so a cleared connector-change bit comes
> back. quiescing is private to this driver. init does not write it.
>=20
> remove() sets the flag under notify_lock and drops the lock before
> ucsi_unregister(). The handler stays up: completions still run, and
> the connector number is masked off so ucsi_connector_change() is not
> reached. The handler is removed next, which flushes kacpi_notify_wq,
> and only then is the instance destroyed.
>=20
> notify_lock publishes the flag to a handler already running. Holding
> it across ucsi_unregister() deadlocks: that wait is completed by the
> handler.
>=20
> Fixes: 8243edf44152 ("usb: typec: ucsi: Add ACPI driver")
> Cc: stable@vger.kernel.org
> Reported-by: Fan Wu <fanwu01@zju.edu.cn>
> Link: https://lore.kernel.org/all/20260718021142.3146566-1-fanwu01@zju.ed=
u.cn/
> Signed-off-by: Iv=C3=A1n Ezequiel Rodriguez <ivanrwcm25@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211150705.2915=
536-1-ivanrwcm25@gmail.com?part=3D1
