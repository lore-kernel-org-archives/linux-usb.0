Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796650438;
	b=gqJDMPnlMHT5CX+pIZ6LDadK+p3ZOfvjz/ATGkilUD1TpUzyROosRZpwAL2jyFo5YbLY
	 2rUIkPLDzHaeTK9+leVzpgLm8M0yPBPe7Gl94DD6L3RN7ZuSwGqmgXlbQjh42hEH55zBb
	 sAS93mECfn2h4ho6G6gfhmoAwR32ZRYsZeMVdAYRiyjPl1OMjokbu+JHJ4wRFFJjeiIhm
	 oqG9sL1phcU/OoNdrXb8iJJE1iEo31h4mRXCJf4itaZnEzNzK86cQzYI5KSQ8SLH1gweW
	 j2ibGV5tI7rjpjQ9/9j+K2s13zzymm1pLC+FelnjCTHmo0pHIEUSnZ3ReodiBsMKI+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796650438;
	h=Received:DKIM-Signature:Received:From:To:Subject:Date:
	 X-Bugzilla-Reason:X-Bugzilla-Type:X-Bugzilla-Watch-Reason:
	 X-Bugzilla-Product:X-Bugzilla-Component:X-Bugzilla-Version:
	 X-Bugzilla-Keywords:X-Bugzilla-Severity:X-Bugzilla-Who:
	 X-Bugzilla-Status:X-Bugzilla-Resolution:X-Bugzilla-Priority:
	 X-Bugzilla-Assigned-To:X-Bugzilla-Flags:X-Bugzilla-Changed-Fields:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:X-Bugzilla-URL:Auto-Submitted:MIME-Version;
	bh=YZ/0J1K0fjVJFSSqAWvum50PnAPzCHcpoq3eNxvcVxQ=;
	b=TqI1JsKrzKojakiWPWOkUR5Rc/fN/onCPGGlJpaEAP2D3kSpIdaYLf6ri0c1cu4hbG73
	 v1uHUblU4PArMAhIjV6T5iSk3Sjj9rl933VPtgzroAIvWuFZsxPxwB5ydTVgqy2Ck5gSK
	 yLVObUt5IcE657CqHNfDq1zOQTiE6wB9+EVeUpuTc7MvTFEKLQut9pyJLFJ2tM1rQbgAU
	 ck2+UIQPKP8l16tw4RzbpV4jwA5lJWRQZU2skl/CvD6mooOOQvzDRvquIL1APzTKSiA6N
	 qkUcM75jUHSJTxaDFb3EtEnbauPtHRvy9gkYO9Ks2yM0MX0z0TLanIZnOG7rm1qE4vQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AHyRr62x;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8C35606A31D
	for <linux-usb@vger.kernel.org>; Mon,  7 Dec 2026 13:33:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AHyRr62x
Received: by smtp.kernel.org (Postfix) with ESMTPS id B5E461F00936
	for <linux-usb@vger.kernel.org>; Mon,  7 Dec 2026 13:33:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796650438;
	bh=YZ/0J1K0fjVJFSSqAWvum50PnAPzCHcpoq3eNxvcVxQ=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=AHyRr62x1GbsU/6F4775MnPzaOKNiGDWEV6RRChXi94ThAYkx8DbRYOak1ItmokVb
	 w1KyAAN82IZXrHGxYXdfrGcvGi2z4w6TzTaAgpZFgiNrZU6F0BPLND6900O85Aas3y
	 jBgzu8+KtBJs45lCBm9nNS7FLaYIzrP9EJCvokMf+s4w/u6dkBOMP+bh4axtfC3Tjn
	 Rlp+VqGKDrc76Pe3RhchShv55nndQJN1qB41iOvQV+rdX9QSR/LjB3YC72/oKA3sle
	 mTcNRY+MyvFWB54ll1CbW8HUkutyzfalLssTe1pI7onwgU5hQznTIJUF/XnTGU3a4E
	 b1zlhSiPMgbjQ==
Received: by aws-us-west-2-korg-bugzilla-alma10-1.codeaurora.org (Postfix, from userid 48)
	id B19A0240040D; Mon,  7 Dec 2026 13:33:58 +0000 (UTC)
From: bugzilla-daemon@kernel.org
To: linux-usb@vger.kernel.org
Subject: [Bug 222360] igc doing double free_irq on resume causing USB to
 fail.
Date: Mon, 07 Dec 2026 13:33:58 +0000
X-Bugzilla-Reason: None
X-Bugzilla-Type: changed
X-Bugzilla-Watch-Reason: AssignedTo drivers_usb@kernel-bugs.kernel.org
X-Bugzilla-Product: Drivers
X-Bugzilla-Component: USB
X-Bugzilla-Version: 2.5
X-Bugzilla-Keywords: 
X-Bugzilla-Severity: normal
X-Bugzilla-Who: pakar@imperialnet.org
X-Bugzilla-Status: NEW
X-Bugzilla-Resolution: 
X-Bugzilla-Priority: P3
X-Bugzilla-Assigned-To: drivers_usb@kernel-bugs.kernel.org
X-Bugzilla-Flags: 
X-Bugzilla-Changed-Fields: 
Message-ID: <bug-222360-208809-bwiRnUtBn2@https.bugzilla.kernel.org/>
In-Reply-To: <bug-222360-208809@https.bugzilla.kernel.org/>
References: <bug-222360-208809@https.bugzilla.kernel.org/>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Bugzilla-URL: https://bugzilla.kernel.org/
Auto-Submitted: auto-generated
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

https://bugzilla.kernel.org/show_bug.cgi?id=3D222360

--- Comment #2 from Patric (pakar@imperialnet.org) ---
error should have said kernel 7.3.7.

--=20
You are receiving this mail because:
You are watching the assignee of the bug.=
