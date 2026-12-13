Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797182606;
	b=oZt5/XJU1KIEtXOR4HaKGK+7DsvPCa+7W442fLlM+26YNBJrumD6q5nBLdp7e4z2daBy
	 DhD+R96COkGm4IqGRCZA8VbHwmM780JBLHCpf5+/EbIIluKB4U0wj+c7zoVb3iV/1/Dla
	 mw1zhyR+FjqYg8EK0LqiGhi02WYsjsG5Mu5JAPpXR6pjZYL3PaeTY0hf9yXx/CWv1D+QL
	 Dvk8/y/S7rN5MGJeadCRCCaGrW9dHQYCk2lX6LV7ZZtWKzIMO/+CeEpGfC5pYfwTk8JtD
	 r6jAHTXz0d32jDuoHzfc8Pq7dgcYJbWmpaA9A0KpYMiz0POeyAOWb9mVXFqVmIwb5ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797182606;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=j9ee+fBZKdr22LLyjN5OoMwFo94qFXYWpJ21lpN9m8s=;
	b=WszFXVo/6sRhB5Ll2sujUl3Mc59PnsQWDRhObe9WFlcGEtM40XJ/MWuuz3nvIqj3WWlm
	 rj/FkEtMdFZrq799yRLgXgh2zMxblbTM0fxNtad8vHVpxTWsTUhI/LiHnYksgs3c3qIVG
	 MwevuzhjHq4ncJCLx8ukZVd3Hknom+k6tk7mdaKPmDZhIlaV7w1tuuZ1vNmtl6seAf4Pm
	 OQvJnwVPaXshtp9/K1xdPMry60rUQlwWUr1e2T2U1+iGC248g+3U15LqIgzymsifg68UR
	 2YRnaAqfeQ/+AnfbcU8SLlN8AHlRM1GlkHJgNtMViDCsW4buO+vSYvtb6MNYydZHUew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e1STbndZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54471606A329
	for <linux-usb@vger.kernel.org>; Sun, 13 Dec 2026 17:23:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e1STbndZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 000CF1F01565;
	Sun, 13 Dec 2026 17:23:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797182606;
	bh=j9ee+fBZKdr22LLyjN5OoMwFo94qFXYWpJ21lpN9m8s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=e1STbndZU4DNiB/g36GfL1y1bY+0upKOjydroQQ/89BC7dl0MKdAWL1v4onDX+oas
	 3ZetxbT5hhhz/heJ9bkTa7JUCCEKvCCUkrffB/2OFXyaS1inRrocgOQk/qU2tK/AJU
	 7Ok26ILUrQHsKaneXOJSDGKQzhCHs5ZW6Eb7At916MUqrMjzZ1ehEnhl1hBQjxL4r3
	 yUn9g56hFqCQEwpZQel7imH+zGlS3o9VJ7qOmx4Huw4BE9bda1SvZBJ+WYa8vF4aj+
	 aqCOHhv8BGBs42rDEtB662iMgar5sVeKo4hDV7aYUrmllQ21Pn6LRXN265PjJvMfnD
	 ftJmFceii7krA==
Message-ID: <sashiko-outbox-267072@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 0/9] HID: Fix locking, lifetime, and packet
 validation bugs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lee Jones" <lee@kernel.org>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261213170910.3500930-1-lee@kernel.org>
References: <20261213170910.3500930-1-lee@kernel.org>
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
Date: Sun, 13 Dec 2026 17:23:25 +0000

Sashiko has finished reviewing this 9-patch series:

- Patches 2-9: no issues found.
- Patch 1 ("HID: core: Protect hid->inputs traversal in hid_chec..."): 3
  potential issues (3 Medium)

A detailed review has been sent as a separate reply to patch 1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213170910.3500=
930-1-lee@kernel.org
