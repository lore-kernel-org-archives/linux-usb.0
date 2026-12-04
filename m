Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796418609;
	b=fKY8SruIJ9pj8iKAg0SS8oXh/J7ALg6cJ5vgRQGrMjyVSwRwo/H3B4AQIy1OYTLAILG4
	 epJdo+sMc47OSaExwcTv55IxAjLppTLaj+Nkp8ypVdLwn2Qh0H+HcU4ESLSkcze+GqCmg
	 vBXM9JdbZuGb9w5pEJNkgYxXI3i53CqQ88zo/azTHdLtCstuYl96AffWWs+WMgPbxe13v
	 8yHrz49fssvtfSDBti3xsfb3Z9Rsdg4GEwpsobbLILzgIEj/a2z9lnsjE9YQDMJiLfSSU
	 Iw9hkxHXEuR4M4P4QSz5hBlZbT2kT/MtOo7KTast/6FWbHppam7wOxHHmlNJynHdf6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796418609;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=AnbTVtVx94fQ+WIkt4/90msi5ErrclBZm3ao/61S4/8=;
	b=qxhSAx4zeiU0HzK69lEOL35xZSTWtIubLe+3mv48ip8WEu82J+JAyZzKEHgP7rdJMJ+L
	 aRgun6PcXt7O9SdFrGY2+a3MWOOjA7ANEB0S0akrHUFixDtbsCuXITZljuOtEr4GQf4HK
	 uilK2jW4tmC5gh94d0r1EJM6ScgRgOZEj0zViNfRtoH0sYsXkI/vaQQIoz7n9FWOma7bW
	 DQQF0HYF/pE1kx2CJsMhKbGJsF6HX454WUzt/NdqbS0SCpROdC4zj6Ea13m7ly47Z8Jul
	 F0S0t4v+fNuBzFfQzHDAY0gJeL5IsuD8b4WB3mBdZd3dj/u6oqVjjlyG88R0PgD6qxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HLojZ7ub;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26937606A333
	for <linux-usb@vger.kernel.org>; Fri,  4 Dec 2026 21:10:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HLojZ7ub
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E74961F00A13;
	Fri,  4 Dec 2026 21:10:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796418609;
	bh=AnbTVtVx94fQ+WIkt4/90msi5ErrclBZm3ao/61S4/8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HLojZ7ubGF9xvSe+y7oPbo2NzilRg4eu4EqFI/ZURxK9nkqJfGfQhJZqQpOoACYuR
	 +gI6q2LlvfZx0Q/i71Hn6Mo7QAlLXwZVqUwlbWib7aeZeUI5MBREUlCGm9Fj3/tHyW
	 0XfknjiNHOmD3zNV8foDDAIzR1BTp2KJTtLosJRHHrNN1pYnqK0k/MQ43j36NjbzcT
	 2al5ixBuAAO1Zlwuq0Rae9RmNVMYX6CdaW13ZnpJkOGqiexfMFZvwAlnR3HyDbJ6dm
	 Q/Rm1bM6F9Z1/uy6cK+AV8u5jMoF76+rPIGjwjpbNTIpe1DeLr6GYzYqnt03LRbMzD
	 qGHOSSGHJzxaw==
Message-ID: <sashiko-outbox-250678@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/2] usb: misc: usbio: fix fatal URB resubmission and
 probe maxpacket bounds
Reply-To: sashiko-reviews@lists.linux.dev
To: "Elkin Cruz" <elkin@google.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261204205138.874599-1-elkin@google.com>
References: <20261204205138.874599-1-elkin@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 21:10:07 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204205138.8745=
99-1-elkin@google.com
