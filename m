Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797348277;
	b=G7+1q0Pg8dBPmBIzS3kBl9svnwbHUxpqV42uikb/24/XqzyPMnVI0nah8QtgFvQIHBF0
	 AD3BKhX8LscWYKvZX6pzDZ57MjQU5rXZSFK7ztArBsdA4Z8pQ9M9Mn+VTnsAlMVIamutN
	 FYs8Vf/fHJKuLCG/zcHsVMb4LqI6B71kTKjna33FEDraDnzBCIvhaaRbC4jSGOHPNeh3S
	 90OTr9rKkzOLYfVXuBKWOyVBat1wa1FvrZWopef4DGE0uK1R4JB7MIhB6QSuHaUkC5xag
	 y9lCfhZB9oCedQJD+Y/2zbn3XCW2C4/v8TX2uSv78RoGBBbTO12A0gwJWahsyWX3EMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797348277;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Gh+76oI6Xx+uOaj2uH3x3IFAmD34pzrlu+md1KlfgiM=;
	b=MRZSU1XlzS5EC5akMdwTiR69OQ6tR5IY7XDqn0VrnNGjFrsEpyFws+D9CuRAgmwWqPXI
	 h9SkXaa/fwg6qrqDhadHJOTyT5Lb5VkwuP+krw5pT0lS7bYJixqtNbEeaEnYLbDXuRmoc
	 VnnqVbPtq9spc60eP3lb6AriFw1swRDYbkWo1OacjbNMDajQvNYdiHFFjWDkhrhgHihNK
	 xfNW4B622FMZHGN5NPQyD6BoxJpvtc5GOO0phzc+Nu/flGCixFYz+ZNxGqbA+TgoQs+xo
	 ESdIlQoJDCYEIMklXAfs5u8/METd+m4XjM4FbEoywA8cKQaJsfWfOFqMllzp6ArhNJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JD+Sk1TH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3990A606A326
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 15:24:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JD+Sk1TH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E21EA1F01564;
	Tue, 15 Dec 2026 15:24:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797348277;
	bh=Gh+76oI6Xx+uOaj2uH3x3IFAmD34pzrlu+md1KlfgiM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JD+Sk1THDIZQ1odTtLjaIpDI7+xeiPR0nux1PGgZgrPJ521coMZJjaYvTCq4r3uEX
	 aD//r1unHRfoPyhjBGgr3FYEF4CTSBGjJ06byCeAMFIjpTJaLdGNncdYLOD5Q4eNVQ
	 rRwdPgz3QJJm0wFn4KaIr3u/mEkFO1YfVst8gXa85Ax1Se7zM9JIjJRdmDl5I8bpy+
	 joaWdea2WoTGDjQmPssimuZ2Wr/Vw0Bw6MrxM/R4/S9gVVH1Zfn4bNchirGauZ4Sdx
	 ziJaMX3OCsU8eDWvX1ET++6RJ/XZuQbQhC3PuBbFIqg64K7kX2Xlzz1T27DUL0lqlv
	 BPRPiWer2Qwnw==
Message-ID: <sashiko-outbox-270945@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 0/4] usb: typec: qcom-pmic-typec: fix Hard Reset
 recovery, support wakeup
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vladislav Poplavskiy" <vladislav.poplavskiy2004@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <cover.1797346316.git.vladislav.poplavskiy2004@gmail.com>
References: <cover.1797346316.git.vladislav.poplavskiy2004@gmail.com>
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
Date: Tue, 15 Dec 2026 15:24:36 +0000

Sashiko has finished reviewing this 4-patch series:

- Patches 1 and 2: no issues found.
- Patch 3 ("usb: typec: qcom-pmic-typec: pdphy: reset the PHY fo..."): 2
  potential issues (2 Medium)
- Patch 4 ("usb: typec: qcom-pmic-typec: support wakeup on attac..."): 3
  potential issues (1 Medium, 2 Low)

Detailed reviews have been sent as separate replies to patches 3 and 4.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797346316.gi=
t.vladislav.poplavskiy2004@gmail.com
