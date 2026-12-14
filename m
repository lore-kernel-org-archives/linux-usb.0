Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797258695;
	b=JIitDSkLvkjRU8baTO2oPd/OX3pzOkjPuG38Ra4RJLZyJFHISHuS9P43pmVjZygsAAtD
	 FlFwtIs1IoVNNCXk//KaKN3nklZMQ5AbrVx+m4NuaF5u2fUuSvILqOTCNHHzXHKUH4sLp
	 YjnVu83YSsDgUxMBL3ptdOkTG8xZ+CurILEjbfEx2FIHWh4y7PfXj43Nj0Dv2eSzKBD0M
	 YfAb6bePDQCBNSL2n9ysy63pkCS5rM9XFhDSGIR5hTShPFCianrzdwl5dXnRxiEFCH2Wu
	 SdhJoFc8uwOzN5OZRX7XuEzEnyrlWdlK5HqGgJ0Fq6wBp1tOKxbzwvKC+GI9nW+P7Uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797258695;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=gQg8oLBEV8zvle0dBVRNbY1HKhr0TEgToel7zIw4cxU=;
	b=Zumh418zaIaOmtgL6IFPDXGfIwlNh+9AreFvNjcsKZkJFlcp7mHLffz/ZAtwCStlBGLv
	 B1d7RHqPMGCnbKy3Km4qNWzJwwCwnwJ3PbZj0DJ3G12Aqwr+V1p7VWRO2FePgp0tIdHX7
	 9OokHkfYtTAlYQvvG8lNP/Uoj/WMqPwXpifeQJnXtufI9qu1MVifE0jq4lLpIYBwX4aMi
	 d82S/RJUvYgk70N6YOWAMm9x7N84jjSKamckckkfuIXjsqcgn/jqyB79f5hIEfr+er+Oo
	 wlcKB2APJEP4SmI/0bnzJO46ApFZasWcN6kSgu5zPF1FlaYl8qf39e9iO3SUtnd9oAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VK3n3E4e;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28173606A32D
	for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 14:31:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VK3n3E4e
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E01201F01566;
	Mon, 14 Dec 2026 14:31:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797258695;
	bh=gQg8oLBEV8zvle0dBVRNbY1HKhr0TEgToel7zIw4cxU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VK3n3E4ewu7u1bO+EKQGw+oqnbaxZTlxcReGuKX5oElmYkirEdskLAc1vUXEjbAyT
	 vOgY5d7F1RVjasRRj4HmfU0TpHphxFZI/LeIoylz0qhGL5oi0jeIcYZXPTl+iJDS1B
	 9sgzrlqN3EMcFzwyw5jSsft8qxaiyRJJm8NG+rs7CaR3rUQs80dFaTWdFslKjdWzTV
	 W7qkRPX/NbTwYcn+eehcOG8GtcTJ4OjLsQzot6UnN1yWr/qmfwjPmCZih+lnuS8tEy
	 dOFTN/UglKboZ2opwzeEQ5aarYdDNG/QNoPAbOd3T5Xz38kBwl5Ytv9aNNa/K62Q/p
	 ijU/cAWW3YVCw==
Message-ID: <sashiko-outbox-268699@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6.12.y 0/3] usb: usbip: ISO receive fixes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yongjin Lee" <contact@marulee.dev>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261214141212.1233-1-contact@marulee.dev>
References: <20261214141212.1233-1-contact@marulee.dev>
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
Date: Mon, 14 Dec 2026 14:31:34 +0000

Sashiko has finished reviewing this 3-patch series:

- Patches 2 and 3: no issues found.
- Patch 1 ("usb: usbip: fix integer overflow in usbip_recv_iso()"): 3
  potential issues (2 High, 1 Medium)

A detailed review has been sent as a separate reply to patch 1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214141212.1233=
-1-contact@marulee.dev
