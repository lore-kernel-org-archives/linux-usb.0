Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796198542;
	b=SMAVbaa3bAQ8DKXGq9fLsxJtsnkZo8cvvPRoZU7pGuPPCANCO8iCdSuZjj1XwODsosRx
	 ZNM4D5R011YsOZticFIbk8RMUCfz9saJQgVB+9Mk3Sk+l8KN7jVRc5LEZ0mt6bIPCI1YV
	 uvzupCqVr8OKEV1QiuzKXZCeu7eROLDVIm/+ZsZyjOvpHt84PCjzo9aMYh2k8+Dos1RPG
	 M65Gnor0G4mP2UfyY+6z5wbsdHcwNj6sDtRXDuMlVfnmlvAS4yOpW3wuxP6dKihsTuXuE
	 5mVF2Ym/pk4YsrDXeIw3Nid9G+zI5K8ZyWwkLGYvxpBq/qDoxBXLaMIWjGF3xXe4l0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796198542;
	h=Received:DKIM-Signature:Received:From:To:Subject:Date:
	 X-Bugzilla-Reason:X-Bugzilla-Type:X-Bugzilla-Watch-Reason:
	 X-Bugzilla-Product:X-Bugzilla-Component:X-Bugzilla-Version:
	 X-Bugzilla-Keywords:X-Bugzilla-Severity:X-Bugzilla-Who:
	 X-Bugzilla-Status:X-Bugzilla-Resolution:X-Bugzilla-Priority:
	 X-Bugzilla-Assigned-To:X-Bugzilla-Flags:X-Bugzilla-Changed-Fields:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:X-Bugzilla-URL:Auto-Submitted:MIME-Version;
	bh=30SJKRN0y7J94l2uaeeIt+zuZD8SQc+UGIQ4yLIOeqU=;
	b=B22d3BGn+lq0T4PzdL3kkEMYvapmQwPoTAlH3m0qtAWt5i8dCI4p8KUkk8nHjwDSonqY
	 djEk8YaWKbUR3Mros9gTRsOZQ1hRk93C2y4DtqR5a94wtR0ndHgRjKzigLSXCr5cDb2bE
	 7EsqmwKNnryeXYGjh4LV9LCBlzQUQf2GYwvnKZFbuf6e1QuawDRnFCnXaJh+NwFS6IVUP
	 WSy0ppQU86npDh23FzqC7Q6L98mDGEIphCzb9ZZNz4cBGgmRhHdmZIXz8VarNUWo7oLR9
	 xz9Yka3+JCvEOwuMZ12+9q7eu8q4Qd0fH0BsFJcrkdCOfVb7eZZ3eWJOObsE4CHWszQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NCQ7PyrZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0186606A322
	for <linux-usb@vger.kernel.org>; Wed,  2 Dec 2026 08:02:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NCQ7PyrZ
Received: by smtp.kernel.org (Postfix) with ESMTPS id 8AE3D1F0089A
	for <linux-usb@vger.kernel.org>; Wed,  2 Dec 2026 08:02:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796198542;
	bh=30SJKRN0y7J94l2uaeeIt+zuZD8SQc+UGIQ4yLIOeqU=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=NCQ7PyrZdJLPhsjivh2Dhzbb5bL7Z8Jqwm5l83aVOYEksov3miXfj2edhAvRpDif/
	 VPOyZpmMQSGLvS003l+iaDedc+wjqfQFV43QbivOeaswNTPOaza1TOEE4zuN1sGGHz
	 M0WrPXs1WaHlCk+DDOr5g1FtweaaDOClxsQgXXvzhgdQdL88m2o3ryQAwcnn1p+p9d
	 f8+gvYY+LxpGa+RA3+arHajdNfCmvG665cKHjVOPGKTMBTMliMlUc5/h67DLoNF6OM
	 NwydVIjyWJMA8BS+dbgwPurrqs8LvONJuNLzjuignQLeYPN+CNlMiuzaXONuBu82A6
	 XjNXxliCKUeRg==
Received: by aws-us-west-2-korg-bugzilla-alma10-1.codeaurora.org (Postfix, from userid 48)
	id 878D7240040C; Wed,  2 Dec 2026 08:02:22 +0000 (UTC)
From: bugzilla-daemon@kernel.org
To: linux-usb@vger.kernel.org
Subject: [Bug 222348] xhci: dbc: permanent "failed to queue trbs" wedge after
 254 TRBs (commit 7ee645963075 never advances dep->ring->dequeue)
Date: Wed, 02 Dec 2026 08:02:22 +0000
X-Bugzilla-Reason: None
X-Bugzilla-Type: changed
X-Bugzilla-Watch-Reason: AssignedTo drivers_usb@kernel-bugs.kernel.org
X-Bugzilla-Product: Drivers
X-Bugzilla-Component: USB
X-Bugzilla-Version: 2.5
X-Bugzilla-Keywords: 
X-Bugzilla-Severity: normal
X-Bugzilla-Who: michal.pecio@gmail.com
X-Bugzilla-Status: NEW
X-Bugzilla-Resolution: 
X-Bugzilla-Priority: P3
X-Bugzilla-Assigned-To: drivers_usb@kernel-bugs.kernel.org
X-Bugzilla-Flags: 
X-Bugzilla-Changed-Fields: cc
Message-ID: <bug-222348-208809-h5bdrTLy5b@https.bugzilla.kernel.org/>
In-Reply-To: <bug-222348-208809@https.bugzilla.kernel.org/>
References: <bug-222348-208809@https.bugzilla.kernel.org/>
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

https://bugzilla.kernel.org/show_bug.cgi?id=3D222348

Micha=C5=82 Pecio (michal.pecio@gmail.com) changed:

           What    |Removed                     |Added
----------------------------------------------------------------------------
                 CC|                            |michal.pecio@gmail.com

--- Comment #1 from Micha=C5=82 Pecio (michal.pecio@gmail.com) ---
It looks like maybe nobody noticed this bug, which is frankly not uncommon.
Since you know the culprit commit, I suggest emailing its authors and
linux-usb:
https://docs.kernel.org/admin-guide/reporting-issues.html

Or if you have a working fix, you may simply submit it:
https://www.kernel.org/doc/html/latest/process/submitting-patches.html

--=20
You are receiving this mail because:
You are watching the assignee of the bug.=
