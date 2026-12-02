Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796227861;
	b=bxN3xwjqMbf/nF06L3HdidVbLHc6NE5XULAsGJEFVWM/Wu4U7juaB23oV7bOgPJcxWoj
	 Heo0aNa+VhSSwxZfjsCbuJIcqKwEdmxV7XR9USOtMmPPvF8HBjZ1iJsVloGay6rqUdqfi
	 NxIfpkqLwwToWiKUnDf1EHEFXtxAogETbXpNOzpWlu+jMG7IGaRT6mgSgE4edyDtNVyk6
	 V7C9adYkvEZq8nkStHPz9Hw5qdu1fF7y2W5+wJ/irDuF8yk0e/jcSgf/hl27yfE8BWPvG
	 SX46ZDBzNnt2enh/bUO7JfHNsNYSkhivXm5JZG3Vh+sGuTcQCaUeScIhuMHKyYh1uLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796227861;
	h=Received:DKIM-Signature:Received:From:To:Subject:Date:
	 X-Bugzilla-Reason:X-Bugzilla-Type:X-Bugzilla-Watch-Reason:
	 X-Bugzilla-Product:X-Bugzilla-Component:X-Bugzilla-Version:
	 X-Bugzilla-Keywords:X-Bugzilla-Severity:X-Bugzilla-Who:
	 X-Bugzilla-Status:X-Bugzilla-Resolution:X-Bugzilla-Priority:
	 X-Bugzilla-Assigned-To:X-Bugzilla-Flags:X-Bugzilla-Changed-Fields:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:X-Bugzilla-URL:Auto-Submitted:MIME-Version;
	bh=pPFWRajInUOk+dszMYPqzZqzwslFW/ic8TbRNyLAHTQ=;
	b=qvHi/lC7lvLSsOQbCqAomwPnz+R1ntKEqYS0J7TSO3KKYKpNt558k6Tc6tVZEty0HB7R
	 kmlIzER7+tu82ihlN1ezRY+8G1HM+cQZGUNxjvYAOv/kaAuid/qZz9zH1EM8RtVUonNxh
	 yN/OkUXkgQTBLWw7uRFQlC2NLLdqNseDFdzQl5P1QjnekAKHeIY449EZlXozp6lD/wVyF
	 ubLDkSl5rIS3Cq1C6ka47BOwrDV8VrUJCeZeEjspHUBhuub9548FuYMowhL1qbS9vcXUL
	 A0piX7H9aFDotW14Pn1OrTsvmktOeCqgIpoD6wid76kPiQzyVgOlJ1ktrLsYkNnUCow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YhZhKpEA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83421606A331
	for <linux-usb@vger.kernel.org>; Wed,  2 Dec 2026 16:11:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YhZhKpEA
Received: by smtp.kernel.org (Postfix) with ESMTPS id 202BF1F00893
	for <linux-usb@vger.kernel.org>; Wed,  2 Dec 2026 16:11:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796227861;
	bh=pPFWRajInUOk+dszMYPqzZqzwslFW/ic8TbRNyLAHTQ=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=YhZhKpEAE12hH0ApG+tNhl4xGI7eh9ZlLQ721271JcLLmxr2zqJ/n5opsCmUUU/dF
	 Q3/XSGeXB3ZNi1MyVrtZ6rsMhbLss73Cd+QlVPnAXYjHjBPns0p/9x2bWywlRxbQ+S
	 PRS5DqiVPlTVbBF+Y5xrOKet07/MzlDjiBVZdDXWNlpCqoxUwT/qjPK/66VfLr2rUW
	 gPVPtilvzteFCOEcAYnjA4iHFLbhP8HeNEmQxO4jAplUXDDKDbMM5+pqHCympsPwrs
	 eDPcwaqA+hFcHen4pcoraIUPZu/XefzX4FqcpHgWs8cgCYO5Sz0aI8e4yiYOo5j+57
	 DYTdDmW3IPpkw==
Received: by aws-us-west-2-korg-bugzilla-alma10-1.codeaurora.org (Postfix, from userid 48)
	id 1C23D240040C; Wed,  2 Dec 2026 16:11:01 +0000 (UTC)
From: bugzilla-daemon@kernel.org
To: linux-usb@vger.kernel.org
Subject: [Bug 222348] xhci: dbc: permanent "failed to queue trbs" wedge after
 254 TRBs (commit 7ee645963075 never advances dep->ring->dequeue)
Date: Wed, 02 Dec 2026 16:11:00 +0000
X-Bugzilla-Reason: None
X-Bugzilla-Type: changed
X-Bugzilla-Watch-Reason: AssignedTo drivers_usb@kernel-bugs.kernel.org
X-Bugzilla-Product: Drivers
X-Bugzilla-Component: USB
X-Bugzilla-Version: 2.5
X-Bugzilla-Keywords: 
X-Bugzilla-Severity: normal
X-Bugzilla-Who: mcboyle1865@gmail.com
X-Bugzilla-Status: NEW
X-Bugzilla-Resolution: 
X-Bugzilla-Priority: P3
X-Bugzilla-Assigned-To: drivers_usb@kernel-bugs.kernel.org
X-Bugzilla-Flags: 
X-Bugzilla-Changed-Fields: attachments.created
Message-ID: <bug-222348-208809-Ym7FFJdf6K@https.bugzilla.kernel.org/>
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

--- Comment #3 from Matthew (mcboyle1865@gmail.com) ---
Created attachment 311649
  --> https://bugzilla.kernel.org/attachment.cgi?id=3D311649&action=3Dedit
patch

--=20
You are receiving this mail because:
You are watching the assignee of the bug.=
