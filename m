Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796106751;
	b=ujK+RLelFtQ406eC6h9eC9XRI4UD4bfNtfFdahDuycccexoByUd0zEe+Qw0N7qbyKqoH
	 9D/+To99K6Jsi3XDUZ4Q/3yuiR5H9rJWvJfEo4w4vVv8HUQfVi+cRH6hvEK8YR5hd86Zf
	 6uinaid6nY1apjZMm6VkAQcbOTvWt6NL1qlMzXxF9RFWMjEw9Ukhb1ij9y8OFg97yjEvt
	 oIBtwWCY8XpuX7RjmXKG7iUiz6DuE7cCMTMWaJwiooRB4Y9NJsCKQNygYsjMSPngNq0qE
	 68XYZDcxF645aDoCkI1TCIkikU1Po5uJiIJ9wXar61ZFEdkQvpePctym3z0aNQ+d8DQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796106751;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=/yNWRky9IArCaa0qo1wjmceXVS26eLtSOLVM7QlTMXw=;
	b=QwYD4lLh2TH+12tq7KSzGXpfkt80eTPaWm/ID4bu4apm+0Qz7ESE1CHGYspLs0InL494
	 ut/iedGL0brkBSZD0k+nnxr1iZoJ1VnnQAyeqPU1g2Kl7liY6aBqTa3xM5dIgVljUc8Oj
	 JrnKwkG4sNqg1U/2xxxR7T0qjOY0iyjsw3R6P2NC680SHUBCI93MB7QDe5eBbYaLqwei5
	 aOgTF+uxYdpVqg9RPfV3zYBdMRBVE2d9yOyNYny0r/9Om3Ds6+7SYtcrxJ65IDJ0QZBfE
	 /FX/avWKOSxuT9g6pHNAiYOU8FqpXJ6xMAkjDoJQHzVYqvtaqDoWPiwSRTskSO6VdiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZXPUtqpY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F878606A331
	for <linux-usb@vger.kernel.org>; Tue,  1 Dec 2026 06:32:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZXPUtqpY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2FB861F0089B;
	Tue,  1 Dec 2026 06:32:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796106751;
	bh=/yNWRky9IArCaa0qo1wjmceXVS26eLtSOLVM7QlTMXw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZXPUtqpY2FMjbuwr+QdW50mMZe6QDWVANWiLyb2fKIyff29odpJ/KQ85Wtu/TOlfr
	 h+BacxEhGTOGkkQZ27FeRC5Xj0HitaUwDjT3mII9r85nHzHpXq1pJERIDn0CHI3mVk
	 8E0wsub7Ae2Z4dF4yHI5BZScwywaO1LpkgrRDEa6jZXtvbnKjN97zIGPsuoplnI+C4
	 AVsEUgW0KQ53qLXaH9FauDuQsqQabI8L/1qkNZ7Xhn6kmsttdRBROfKXVF6bWF/Mj8
	 tm4ESTicJu7aAIdlxLmFEMVhmof66iNnMUOF1EP0dRM86xDWSg7iTYseH9JW9dwSQn
	 J+/eZ04AdNixg==
Message-ID: <sashiko-outbox-242715@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v10 00/12] r8152: refactor and extend
 RTL8157/8159 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chih Kai Hsu" <hsu.chih.kai@realtek.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261130063123.2408-1-nic_swsd@realtek.com>
References: <20261130063123.2408-1-nic_swsd@realtek.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 06:32:30 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 12-patch series:

- Patches 1-11: no issues found.
- Patch 12 ("r8152: enable UPS for RTL8157 and RTL8159 QFN68"): 3
  potential issues (3 Medium)

A detailed review has been sent as a separate reply to patch 12.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130063123.2408=
-1-nic_swsd@realtek.com
