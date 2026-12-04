Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796356740;
	b=otKgzrirtvK30mVtkU2pHIKxVuU2zIvUrJM3b2f6gT0gz5knPIxfkcsBkRftX75p2Zrj
	 QKhfm3Vj+UME5RXBilGc+VF92xvFPa8IrkeLT6pXoDd8Zr4ZUATDNsgAMhiEgDF+3vGVi
	 0OigC+WxDwFjzpHN86NmiDDKLAOntQbPDPHPqB03aX9q/1HBGXIY1jCOxDokAhnLgSNUL
	 XQiORtkZ6aTQcQJMg0Z5rH3Gr5YGUFNmIc0QABTx9lSkSaq88ZK3NAFGRnQXuAC1sWuL5
	 QipyyU4mDllwpRWd5fLVWUCHRrODB4N7dTkIJh3S7l/RF94q2vdPfaRslnEOVRUaTUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796356740;
	h=Received:DKIM-Signature:Date:From:To:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Disposition;
	bh=e4HZghPgdeAnPV9un9pjR3Bu2X7RECmCyERX5nlmmcg=;
	b=sdlZK7rf52jemVmn8RCYM8fD9IwifiJWfK8Di3rZoovDf1bON5clvEH3D+HVQIizqCQe
	 T+jm14XDSffMm44BP6/Pbh2h/sk24TFaWAdOE87RY6vSxFHV8EmNQGqFAe7OzJ0cSpLwU
	 brhRjiFfTIGjNwKRrqv8fcEgbk93yWYD5Adtn72aVv1E0PkZe/V/IIab3m+G0Qh3hY9r2
	 KdD0l/iNMkrCts2y0rhz6zwiuab0DvIyhZpdx6bPToLPOjK2QZsZmp+4TjJZJyl5E/OI5
	 brTD8WVvFKnS68GcSz8xzFTWg/J4Whi9f3z0gOYcBl2/XjcxgK0WA9oDb9wEMouBGZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=W2KpaKaf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4344606A322
	for <linux-usb@vger.kernel.org>; Fri,  4 Dec 2026 03:59:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=W2KpaKaf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A96ED1F000C2;
	Fri,  4 Dec 2026 03:58:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796356740;
	bh=e4HZghPgdeAnPV9un9pjR3Bu2X7RECmCyERX5nlmmcg=;
	h=Date:From:To:Subject;
	b=W2KpaKafIcyK7f452uZh7TVtcvEu24m3BsaZNTHlqA0pKxAkAm80xa79TVoqm1SAx
	 9ZPfPm4DxZVBM9A6Onew7tR1KtKn7w0vDls2f5AGr2percYfd3rHqTc2muUyJoazZL
	 eUc5pNIpi5VsSljC33CPJoaFso0B8rfqWbOP6F2c=
Date: Fri, 4 Dec 2026 04:58:06 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: linux-usb@vger.kernel.org
Subject: semi-caught-up on usb patches
Message-ID: <2026120420-ravioli-habitat-af61@gregkh>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

As people might have noticed, I've been delayed on USB patch review over
the past few weeks/months due to dealing with the flood of
security/bug/cve stuff that the llm-labs have been pumping out.  But, I
think I've finally caught up with almost all USB patches, except for
stuff that was sent in like the past week or so that still need another
maintainer/reviewer to approve it.

So, if you've sent any USB patches that you didn't get a response from
me either that it needs to be rebased/resubmitted, or that it was
accepted into my tree, please consider it lost and resend it again.

thanks,

greg k-h
