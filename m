Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797378815;
	b=dUfaAW7rWYDP21j+jcgdbSh0KEmvmxScOMcUK32xFz/xjz1vy0uedmBIobxZ7sc2f27i
	 4U6ud3buLVMG4iwZS9na3ePnwX7Nmgh7ub1siAMf7zLL1pFVzV+fuoRpo/kmJgSPegypj
	 zUQoWKzOl/90Q+hwcNF7XK4qDs7/6wot5+b2edvcPNmj3MHU4Kdoykadm9cn1q6fv49XT
	 00hrjOn/RcjF4uEo+ZAB4U57g0kwXJA9JafkKC0sPAHy5A5tP8tXiwDr+d5j0kl4WZg+s
	 iTsd8XcxRdqkvliS/uZ5dQ3tTcgbPy64XJKKTCymGVlDsMfsRxa/IN/VjY9KtHZBiEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797378815;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=t1ErlG6J88WdRIBuw0CTfRhLCuHYwpF4owXMpbTPqJY=;
	b=f3a4gdgVqA+VZ3vz5Wu+VcLc5BBJmF+rBXFl1F9xEFnrHo87G8j3VJxTsYb7kHco4hAM
	 9fjwSy0bv2LEEdkwtQ9MQBeuUy8sKiOP8hbYFk0WDaKZTHP+BS0mDLv3d3pZy69eMhuaR
	 SSrNN2D7nnfL1SyE0sOEwZtQKpdiyJ6UKYLQEdXTNSWSK+xuwlBfiFDTl4HpZvvH4ZuZ1
	 o3PCTLLvIuilobKhJ9rRkI4JQ6UVPF5wyfB1pJ/+KwRaOPwrG8JY1Xc7odPnmXxIUgF3t
	 o7j73ysrOH84wFunvQG5rnGcyl+X2mxqAalTOh1xZXkXwosN2a20yXC8e/td8aRyPjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tr6mWhz3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5FE3606A327
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 23:53:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tr6mWhz3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 68A391F00936;
	Tue, 15 Dec 2026 23:53:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797378814;
	bh=t1ErlG6J88WdRIBuw0CTfRhLCuHYwpF4owXMpbTPqJY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Tr6mWhz3D/zcgB6z+rb3FWlGuQh6dA4EzMeL3W9h5vh9DGxLWfT03aR/XgADz5aRB
	 I6aIWrJJ4MvQInlxP7R1R/GmNeeZD8R5T42lxjmvBB7nxTxvn142YXmQk3oyR+fQCi
	 39/QH383m4GO/D/DzlJfLdWR/HB451Pg9L1fLeSDNtLj72s0b50vclZltRhBbRUHvD
	 W/r5O1i80pOXwSCABMmvVwnoC4kHqWW/pHqpj13KhDJkg03X4RMjX2nfLsnXlp9sDD
	 6pwDmpGOKGhknTn7RzIZ/nIpN3f5ALOs9jaF/oDqBA2g2CaZPQ/zuNkw5zcb58tMOP
	 ERxl6YC9WBLCA==
Message-ID: <sashiko-outbox-271641@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/6] HID: hid-lenovo-go-s: suspend, resume and RGB
 LED fixes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Derek J. Clark" <derekjohn.clark@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261215233634.1433248-1-derekjohn.clark@gmail.com>
References: <20261215233634.1433248-1-derekjohn.clark@gmail.com>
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
Date: Tue, 15 Dec 2026 23:53:34 +0000

Sashiko has finished reviewing this 6-patch series:

- Patches 1, 2, 4, and 6: no issues found.
- Patch 3 ("HID: hid-lenovo-go-s: Keep cfg_setup re-queueable ac..."): 2
  potential issues (2 Low)
- Patch 5 ("HID: hid-lenovo-go-s: Use brightness_set_blocking fo..."): 6
  potential issues (1 High, 4 Medium, 1 Low)

Detailed reviews have been sent as separate replies to patches 3 and 5.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215233634.1433=
248-1-derekjohn.clark@gmail.com
