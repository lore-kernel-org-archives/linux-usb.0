Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796115954;
	b=jGk1J02e6wtmWcMIXxgdj0OHcuRDGGPlJEOnROaFhzymx7pQ/mZ5JbRqwujGicesE116
	 boI/Ah9SiVqLscOI3jRFk08BAQf13jB58qTH1V+xVqOMVRXNvcvhTMmE0fcF+elpGV/Wo
	 9WrnhnLYR3bCtIO87q+gVJrCD+utkNMnjzpR8KBXi/ckNCI8ckUKreluXmn/XWGI32oOG
	 6xDXozhPP7KXuVSt4l5hVWV1oYfKax1stnwbFqiUWI/1741GbUgm5jYXGBD5hk9y+ESPx
	 StuEFr0cf+qK26wB0MwhPcmddNN8BzRiMkwnPjWwitndRTXWkHgbcLyNzphAXPEiIaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796115954;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=Q418UUQwGcQggP78/SpKH/mUPet0r6omKIs9EpB/StY=;
	b=114sHapNA/0cEAwSuJT11Mbh6AGURvlvmlhgXevIrkEkeJFUr6V9OaTmbt6LE75TSvVu
	 EUcrTzBoQSFn5sn9LoZj0tMyVniNF3btdZRO8pojhwyWzrh9pDmAn41AyOD1MMVN7mZJ3
	 yyg512P7m9129jroHjxVRrdjZTDjecAoTDlRWhfDYipEb1cacdi4KJtpF5m00iBUjqG4u
	 GOD0PvlwH0JF2xGRybMJEYLpsCrfp+dJAxocldlX0Dgj0oCRFOA7TM29qKD9niihnKH6y
	 LuQ1I6QOJyyQyfvxnDlwo/3/0/2JlqFNEEfFOFvZBsLY8w3rrutwX0/bX+Nvwr+/X8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="d+/SVbVU";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B497606A32C
	for <linux-usb@vger.kernel.org>; Tue,  1 Dec 2026 09:05:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d+/SVbVU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 639AD1F00897;
	Tue,  1 Dec 2026 09:05:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796115954;
	bh=Q418UUQwGcQggP78/SpKH/mUPet0r6omKIs9EpB/StY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=d+/SVbVUMjDElQNfpsHAekPQeBGBZBsQEkT92jK+rqrE6JWsh+PDxyls1HKgWOs7x
	 ePodT6YIOWhmJb183xogaNgNiMv++NKV9uxs7GyS6+UCFTYrK3QKXuhdqRCtyN1X/X
	 yW07c3ywkDe6HE37pqwkf3gm4X0851qUV0Y70PAHT92MqCLI/ezvO7ktxvJttIMsXS
	 q2fn4Cx8ZgOEnmbPKFoCdCo0SIanE2RGumM3I2XhZNig1l5WQBsV4dzLVM56ee2VKw
	 0x6JRs2aA4f9AdOFQZOgBqnygW/dopI1puPKygd7TRZO8wOtSGQLDnB46cPJG/OwE2
	 J9CNMP4kqMLug==
Message-ID: <sashiko-outbox-242909@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 0/3] usb: typec: qcom-pmic-typec: properly tear down
 port on remove and shutdown
Reply-To: sashiko-reviews@lists.linux.dev
To: "Neil Armstrong" <neil.armstrong@linaro.org>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261201-topic-tcpm-qcom-fixes-v3-0-8dca0188915e@linaro.org>
References: <20261201-topic-tcpm-qcom-fixes-v3-0-8dca0188915e@linaro.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 09:05:54 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 3-patch series:

- Patches 1 and 2: no issues found.
- Patch 3 ("usb: typec: qcom-pmic-typec: detach the port on shut..."): 2
  potential issues (1 High, 1 Medium)

A detailed review has been sent as a separate reply to patch 3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201-topic-tcpm=
-qcom-fixes-v3-0-8dca0188915e@linaro.org
