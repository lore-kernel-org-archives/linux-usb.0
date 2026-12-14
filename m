Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797243605;
	b=GS6ozCmh5Qe3nXpHzxzExKX02Kb/kz+2rX8tyRMqoHQi2yJ8r6oKVLo0bLx7Q6g31sI0
	 +h2vX26jPqTH/DPuPg4XqDo7Agl5zxksXivQVUdGVdVzygJSAqfid9SsxyKmoPz4qCx9a
	 hq9LFF28GNMQavoPMU9CA+pKgH1GPHVeHVNXQtZFEX4/PS4WOvOGFub+3fDz04AgmMyKz
	 hbRgb7EKvIawI+Cs4ZtEub/kFf9Q45pfo6eLC1/nN/MCERrQSkRNKtgH6TLRyW9qqGXAd
	 ZrSNhMGIXnqfr7kEv90WN+PWk7X1qm5FA3tpKaji7/+lA2WPMidJm+rY+JlpzdrqvNg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797243605;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=OxYuFjD1CDTxtbmu0FDpk6GvX/Axux2p2ixphcQhws8=;
	b=I8F7HtDes/krYUA2/+YdzYNdhq/XmubDkKC3sI+Yo8p8PH6IubltX25c+d/ByUEdTdGU
	 gYy0uor6tRaDTe8RjW0h0e0rpDMVRaOBBIgruzO+RydWOdxl2OZJwSfYn2Q5UJtzgvYwR
	 rg41576W3elGuBabxVYxfAazkTsLsaB7JAnoGzRbCHAzk29zL/uOrRTiX9TQpCU/sM3lI
	 Y7+Io4lc5A3dllmr1qYDUyebh2wrWdAfEoKIhRUDR0mv8L+M8dK26Ni63FqNOEYuDsoDO
	 mVYRotALoaP+itfPwbxLmv8Lis0NyL3sMYFkqRdihTHQ0POfCdnpoX9KZ8UB0C7LH9g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dqwBwhf+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.171
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6A5A606A327
	for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 10:20:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6A5A606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dqwBwhf+
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-55ece5e9717so16115531cf.1
        for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 02:20:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797243604; cv=none;
        d=google.com; s=arc-20260327;
        b=LyHN/FjBdxNRugtOAjR/RQRfx5Jn+BxNzrFaRLEuRmJXeKedALsxdyL4gNfZqQ6IdF
         R06e6+Aeu5xRDkpYC1LUl8tu8/S50iOWUhHsW8xPhmH4ZlW/eyM9lKBFyF5fcT9xC/jR
         8A01vfTthqtHxvbpXLzHk97XCmpqYbDD6Cml9/V/umNF1bNomxIt2UALig0JeKd5FW16
         +EPxJDfEK1zBM/WggmYqZkhMCr3Lpoo5SIKzdnk0jilbjrNsqw5+xufV5f0UzMcaWeQN
         mAomAkUXV6TI9xRY9aDlDVBeaefzICzm6mETnqqlsmcDojmlgvYLSdhha2Hp5WN2jfQp
         pAOQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=OxYuFjD1CDTxtbmu0FDpk6GvX/Axux2p2ixphcQhws8=;
        fh=SwyCmA+y8VntGrdckBR2QBDRPzw4YpAGHE+xYWen9o8=;
        b=cMKmLNmu0Pg+4um/7GN54y3kzTr5R7r3p6iB/lohHGUhNJdDc8Fk7kEEXlTyb62s8P
         xSkFyDqAyLv/JhOgBpI2PdCanVHSxD8CrzzPPp24n7oHoxANIw32ZJsU6yFImCKpis+D
         k9+QuR9dm/Qu5fQqcyiLP+8cYU95VDPHab5oLhxnUppPqw6DWtbsLlkLQaWYF27Sxco2
         f8DV5kO1vA9GnRLvMOw/oPFGyteJNjrhU5W62orYxg7e4c7hvwTukM6HRPfEdmV/5NK8
         B6/JO1qMYZoNymX/O4HxfGHdN4jcA07LKibC3jed68AFa4pDAgUgL0K+iKBIqY+t11rP
         qyYA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797243604; x=1797848404; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OxYuFjD1CDTxtbmu0FDpk6GvX/Axux2p2ixphcQhws8=;
        b=dqwBwhf+3NB/uprTNz06to9jU7A6AaR8N0SKziwnyx8+YtxXZGASvkSH3vGEUs3hb/
         rEpji2YEyD/YWhnp31F94w6dxA0FEoB7tphbYsFMuIRzN42PKECipuYdfn+qOydiEdKG
         21nyiyXWmsSLeua/+VuWu/MAXMUFnA4poGzz0WIDVuLXUOBx8Hidztv54u0nuqkg6ipP
         g41aoDG/C9/w5Fb1dW8VWUXDak5r9sGKGH0cZPqw3cy6gipjaZ9xi5OPr9i9YN5z0tV3
         g/duFNg0BmElH6KxdJvaYD2+LrG/f7HUgJczmDZaEJMUPA5JLph+K3yqlD9P9rpAiemL
         VFww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797243604; x=1797848404;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=OxYuFjD1CDTxtbmu0FDpk6GvX/Axux2p2ixphcQhws8=;
        b=PZ6Fmu+rEkrrZW8ZWsDIWbkUq2oJY7g5xerUUaa7DlBkBAEBa6RjIY7WAYsg7db4au
         CJj7v8n1RrphDbAaKOlIwgNtkb0Ueu4S0pZXxy88aEnIGc0OxWoRf2gasQJv1+NwvQm6
         rG0CCF0QKmscNKjqsv9GJzuLMYuVQHo2tsi1NKCcjaEPmjToNL5Sz1dPXZZsU4dSPmrM
         gB0lKqYvuhCCa44keECw5T+Ph16JNQyOkLiBqXZCy1HEWH7hvUYN0tfIKbOIwPzeIA6J
         kbejGxTahZVcfbWeU5UXSKLnff7HmeKjchDZ+1s0QsrkPHEKscIOxtRTV7hT56yZa2+q
         VDNg==
X-Forwarded-Encrypted: i=1; AL+hErF1oLsyEqW6DvnqO6mncSWemW8OVyL3O7F0jWKqADPfLVjvUEXcslMDYIjGZDRuvQqaEAvdy2wfWdg=@vger.kernel.org
X-Gm-Message-State: APuU4Z+wOjWXd33UoFfzmE2iQv9ffnB3BA+1d/rec7BXTfFq3LTiWq1p
	vG2ZcGTVusSPRAdYmAemqlE1FkQbfYpPvCNB8E7xeiWlAh+HD4jgbJTlgAYsaf+1nqxwxfm4ZV7
	LrlPCjBGQts40cNAv8Tuloc9H8tkNqMo=
X-Gm-Gg: AZFdTZcdS4YtVg1uc4JFprnOLO4fC0sOBBsHNzZ6TAJ2IcAyHBIlJc5ZmT9vtDqM6On
	zfYoAwx1EesUafVp7o4vNOq+NxT5tyTXrYH9yYb+W1MwZRG5/3RlPZgBQ7OZfbD20YfBSyIWnA2
	imtRHR+iF8IgQy1UuYPB8bFBpb/PobNCtJC7WR/hNIbwgaEWsDIo/prPso6xGUqeid7z2D7AA9T
	T9lkwsmzn4IXkOWyy8FbkCq9wxc/i5/2+E5lpLYemtaup3V1Kp3dMOD0EUIt3XFCC0oT87JK5tG
	g6KkErDWkSkUNeGY0K0N0+uReBmoE5gOXNyx0vmI5f8bAIExREb1f1NEfaPMFP5JMzJLgTkCYfc
	iA40CYQ2HUgKfB00mrtvaJkefOSwLzK0W2AAlLh7oTJuqNpkvzt4EXMsknOaEfKjHomwrbp3Dbn
	zHKhZV1m27c9B5rOUN8wK0W8J55HdRadH+3/WRVpT+Qro5/rW7m2tsUEtUpw2XSpkxGa6FJfrFN
	+Ne5dNme5h9/EPd2FH69w==
X-Received: by 2002:ac8:6110:0:b0:536:68ca:af40 with SMTP id
 d75a77b69052e-55ea6b7be1emr127144771cf.36.1797243603543; Mon, 14 Dec 2026
 02:20:03 -0800 (PST)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211163351.63686-1-ms1qaz@gmail.com> <20261211163351.63686-3-ms1qaz@gmail.com>
 <20261214105409.60cc0af2.michal.pecio@gmail.com>
In-Reply-To: <20261214105409.60cc0af2.michal.pecio@gmail.com>
From: Mateusz Sikora <ms1qaz@gmail.com>
Date: Mon, 14 Dec 2026 11:19:52 +0100
X-Gm-Features: Aa3M54oY3davq3Be4sIsg8LQW984C011gaV7VXvcoaxx-02t_U2gw6MkeLO_Uak
Message-ID: <CAJVRaEV82EAg_=aTBWv1r9g3wTzxB-wWpRfj9BMv8oNPA67CCg@mail.gmail.com>
Subject: Re: [PATCH v4 2/6] USB: core: add helpers to kill and poison several
 urbs at once
To: Michal Pecio <michal.pecio@gmail.com>
Cc: Johan Hovold <johan@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Oliver Neukum <oneukum@suse.com>, Alan Stern <stern@rowland.harvard.edu>, linux-usb@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Mon, Dec 14, 2026 at 10:54:09AM +0100, Michal Pecio wrote:
> I would say: so that all unlinks can be handled together efficiently.

Thanks, I'll use that, and "host controller driver" above, in the
next version.

> That's behavior change for every caller you are about to add.
> Is it correct? Is it necessary? It it a bugfix?

It is not a fix for anything I have seen. Alan asked for it in v3 [1],
as a urb unlinked first could otherwise be cancelled while a later one
still receives data. As you say, that only holds if the urbs were
submitted in array order, which for these drivers is the case right
after open or unthrottle and not in general; Alan agreed to the
kernel-doc saying so [2]. The loops this replaces went from the first
urb to the last, and ch341 cannot see a difference either way, as each
of its urbs is one packet.

I'm fine with either order. Alan, would you rather keep it reversed or
go back to array order?

> These checks seem redundant; usb_hcd_unlink_urb() performs them.

usb_hcd_unlink_urb() dereferences the urb without a NULL check, and
entries may be NULL here. The dev and ep checks are copied from
usb_kill_urb(); I can reduce it to a NULL check.

[1] https://lore.kernel.org/all/981d4d69-7636-48d7-818e-3968f17fe290@rowland.harvard.edu/
[2] https://lore.kernel.org/all/ca31fc3d-db0e-4fc7-a9a6-674e33ac7d56@rowland.harvard.edu/

Mateusz
