Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797491146;
	b=Rxe9BxgulGLc7OkKN+oFdKBNO66xmAWCdY4Rmvn8uuEzyw51GVCeaQvQ5/TDmFODU3Np
	 jGS6f3+8ri/Hy9D+mfjKU/qYNsFuJy6X/qS0//Ib1mfHxZHGzBhlF32uy+UJtPzS4H9bW
	 9mpTVJfdMawu+U3C7gUUfTEeXY15vVh7/5iL6IxeWkmz4UrJZyUHuNYFCQAPW8AUQa/Eh
	 KXP4OeyhgxvFSo6bwYIVFOguukOoyG6A7cZYDSSF8XBWtnxPVrN1Y1BmGdg9fTe33iZN/
	 j+yCpCbxLvHB/9N0KoN21dj77ejqSGfo2GUSZh7jKrVsBAls3knWuzd5USP0NQuFHTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797491146;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qcMifIGsMY/EDKB0n58dPdDq+jKQ35C6WimndZvuMzU=;
	b=iyL2mrdvbuAWsmBjmRfN6dUYEpa4KpZotLk9vgYlYU//FxexpwLbCCOUroW1VbbIRZJu
	 l1fsNSNJHg0zsxdkVT7iF73kz7hE65vV0VZpvb4LvaHThRYErYm5aV0XEWByXvP7Asktw
	 mYcOt5W3fr9GMcIR8+gQ0BrcdcLvmjexajORPJekcPNtcnhFpAJUJGWZJ5P+r0jV1P3wv
	 NuimxCiGe2VnJOgosTVs2/dzoVNpK1Xk+GjdR4W3FxuX9kdU+NOVyJlGuGpcRCf1k2xUB
	 R1oP1qgxRW3EyF/NmQ5bGE+2jWYGyI1QXo9FbJ0KnQIrG6ey9MA3QpH8Tf+gVA2KOzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gVrX9r9q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16BA8606A331
	for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 07:05:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gVrX9r9q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 94C021F01564;
	Thu, 17 Dec 2026 07:05:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797491145;
	bh=qcMifIGsMY/EDKB0n58dPdDq+jKQ35C6WimndZvuMzU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gVrX9r9qSMOa4pzMAcjIXUVYqG8OLitPpfyyfCVlhRIws9KX5xjQMy4nRn8IXGDMT
	 p2mlssh7MUZy3fMHPgoQx5AIGvf36BcU/ErHd7edRWNnL7aUbJw9JQLviSeGKcxM9o
	 H25GmJidzMCkKo+8FuaX2tgQ34yRhejGh0Niw7wJyi1QZbZqGOIGn/kQGcvilDjdzP
	 PsgIVD9juTVZEsWJBYprtEzS/lku9AhEjOlQOvLbkihBsykvZ+3/YafCuzl9W+vTrL
	 EdXUvlielpluVFPvI6TlABgNION6jiVx4S/KT+M9H8hOrkl5phTHJQXkA1p8tgtMYO
	 PDdcZ6OtneDxg==
Message-ID: <sashiko-outbox-274656@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 0/4] usb: typec: qcom-pmic-typec: fix Hard Reset
 recovery and support wakeup
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vladislav Poplavskiy" <vladislav.poplavskiy2004@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261217064441.54496-1-vladislav.poplavskiy2004@gmail.com>
References: <20261217064441.54496-1-vladislav.poplavskiy2004@gmail.com>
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
Date: Thu, 17 Dec 2026 07:05:45 +0000

Sashiko has finished reviewing this 4-patch series:

- Patches 1-3: no issues found.
- Patch 4 ("usb: typec: qcom-pmic-typec: support wakeup on attac..."): 1
  potential issue (1 Medium)

A detailed review has been sent as a separate reply to patch 4.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217064441.5449=
6-1-vladislav.poplavskiy2004@gmail.com
