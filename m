Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797844803;
	b=RpiYAP3ULXu7nqM+ohYqjQ/RQEqqmEN6RbJ/ylrbwMdcbBIZQMHUFK4NiAZItb/xA3Ve
	 8quTiUBia5xo5chWhTyzw5+OQQX4RGjxKxAIXXGMfXbQILdlZvMn5ZEr/Awn+dnQfdqfQ
	 /4Kr7fxQBZNZxdFx224Ppksc149RKo4T/037JxjcnYjpGez+byaW9dH3HTzaWKXWpQdVS
	 CSDaXfxN3Y8xdXHagdPbFG1kacu8+1ZSDo9PcO1hvuesxp75fU6PGoyMgnTbmq4eZkjyp
	 q7MmT5u4aMBe003rkhbEV+4sjy5A1gjeM0OcvQWhgp9/GHdxjr0zXFzIYSQYVbJ4ScQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797844803;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=g1cJFsb7y4mRUbILNF5iZjWZiGZnXacqElKR5aZrPy0=;
	b=HP3PaEvPyyA0sipcH0gxSSr1arlrbaDt6/h72aM6g6acSq9HRwPI/AATdwBV5yhtd7Fp
	 SR9IKhD9R+b+BcH7sfK901VfNfVA5bH6WjvVeboi9pqNsksp3xMD4n40rak7kK1mZgfxb
	 Zw8DBT+iR8Ai9icTPCC1ipVvBc6/rt8jyNCrciwg2v+u6Kmt/7FC+iAEnNPhg4f4jJSCz
	 XrexqMzoLISfmtpkggwHtqN7SepcF7AZjw34eoYELUfowY0z0lvEHFxXW5XhytV3TVAD+
	 p79wApZkWNjNC1QCPqGYTluhV7Q+U/NNhsdbgnA+RoSZTEr3HruNl5i6HQQu38G/DyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PA7rY3L3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90513606A685
	for <linux-usb@vger.kernel.org>; Mon, 21 Dec 2026 09:20:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PA7rY3L3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F32401F000D9;
	Mon, 21 Dec 2026 09:20:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797844803;
	bh=g1cJFsb7y4mRUbILNF5iZjWZiGZnXacqElKR5aZrPy0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PA7rY3L3gRAyMiPSWOddMrUWv67E5cUiXXfjTFEaNIkaR3cTLdtlBmXT0GJG8uSIa
	 cEIO0XIO+c0GNIPQBpI1uU/oLKumbxLIJCtey2enKhj+VZKUYf7mYsf3v525bQhj8a
	 wJFch+04m1JmYaAODOfN61VOFxAo9r7bDPs8gwzj0RJ8lQJ7rw2husXaaZf4nhGHQN
	 xolDSOXilintR4Zr1Bw4nQMWVp94h4JWbUbQ42EPVH9lr0kv1qwNmVuaYoDPWLpiOc
	 HOHv/4CdbiSywyovObvQGmMxaJQYVwMTdlY2kqlGYTDBQO3+QUY92X28XKvnF5Votl
	 o0qA6zN+c+WCA==
Message-ID: <sashiko-outbox-281326@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/1] usb: core: sysfs: reject root hub removal before
 unconfiguring
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shiva kumar Martalu Gachanti" <shivakumarmar@chromium.org>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261221091449.3574914-1-shivakumarmar@chromium.org>
References: <20261221091449.3574914-1-shivakumarmar@chromium.org>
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
Date: Mon, 21 Dec 2026 09:20:02 +0000

> Writing to the "remove" sysfs attribute on a root hub is supposed to be
> rejected by usb_remove_device() with -EINVAL because root hubs cannot be
> removed. However, remove_store() calls usb_set_configuration(udev, -1)
> before calling usb_remove_device(udev).
>=20
> As a result, writing to a root hub's "remove" attribute (for example,
> when userspace such as usbguard rejects a root hub after an -EINTR read
> error during suspend/resume) unconfigures the root hub, unbinds the hub
> driver, sets maxchild to 0, and disconnects all downstream devices on
> that bus before usb_remove_device() finally returns -EINVAL. Because the
> root hub remains authorized, subsequent re-authorization attempts are
> no-ops and the bus stays unusable until reboot.
>=20
> Check is_root_hub(udev) before calling usb_set_configuration(udev, -1)
> so root-hub removal fails immediately with -EINVAL without altering its
> configuration.
>=20
> Fixes: 253e05724f92 ("USB: add a "remove hardware" sysfs attribute")
> Cc: stable@vger.kernel.org
> Signed-off-by: Shiva kumar Martalu Gachanti <shivakumarmar@chromium.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221091449.3574=
914-1-shivakumarmar@chromium.org?part=3D1
