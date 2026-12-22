Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797943630;
	b=fp+aRr7deP+Uge/3pBmnVfyki2QsXmbEC9RZGRkUN6KVAF8YHhv+Tbw1f/lU/B5eEHV8
	 OYDJ5w6cu6+PL5CbznCA/teECoF7jDgR4MIN5BAcUPms2eNXvxKSODYxoq2In07t1/eZl
	 xnRSUb1QNw4dhOGAPTKQa5EZTXFTCPHAg1YEx4FGg2iZJ1uliJeY2ERidtjL5xdRTn5QO
	 cVFAhsF/41GfAYlyZTXTb2N+PZUdyP4JjnpNB9lWEpIfwF/ZzC7s+pATt2ARohGS/U1Wf
	 J6C+5OR4fEdq4OodZzqWgw3pS6TlSDxbto/7CbbqdsZBAZzbbk6KQSz8ROdQ32Y05iQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797943630;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=yIWl0hOq3nCwa+ShozxNXLtSBChYaGq/T8XxTCRakLQ=;
	b=5UfW7BFV400RIwmgT/tQAWnqywJ9TbD2LjKxbG1nWvTI0zUuR3FujexHS/UUw32Wy6Ut
	 Wik7zA3qS32bFlvqBT6mYCdc9Hjt1TwMCycFXmc3HKb0wKhuOXTbLeop3n+VgbzA5/eNp
	 /F5nZXdHzDe+lzeAqlaJ/VZIqa67q7no7qBvJ41JlROZA1A1O2cLflc39fo9yeSbZ27mG
	 qb4FNC+8aWhwe33h9PfiibvzMakWS6nVNg1Pl2rJXkzY0bbhoSoRO66U/5MNObb+Colvn
	 7zSvoRjtXa4SIhf6xQhnTgcqVXGwaG/qWLv6pAJ0Dlx4V0odoQtSBSlRJPIcao+ywIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tFM0nttT;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F02F2606A31A
	for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 12:47:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F02F2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tFM0nttT
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c55abbe80d3so119409366b.3
        for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 04:47:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797943628; x=1798548428; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yIWl0hOq3nCwa+ShozxNXLtSBChYaGq/T8XxTCRakLQ=;
        b=tFM0nttT7EYZ/ZiuBm2uXKu3deXzpoXTUqyFm1E9alt3mFHFzWMeL87DVg188c9GZh
         OWeDM0gMRFLy3XH2eJSrvpFqOPrZA8xX4bCHrjwBA3YbMYL6f3uOx0/5kucNXWpUkTiP
         atrQF9m9FC1TZMueGf/rKmbPXU9X4QaWxEdW5g5UMmBiO030SIt4dqctOH9w3+EuVYOi
         IFwVw6LIEB/YQ7a+SnwdQh/vTbYJ7BAP+bhHKE95SV7qlFXet6XwaLNRDoJtD8q6paKV
         5qWSEcUOio1N77g3iSJ4gJGyggGeVoCM4E/Wf2l10VqHMCx9uTQ+ufPykf9xHMxhv6JK
         mCyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797943628; x=1798548428;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yIWl0hOq3nCwa+ShozxNXLtSBChYaGq/T8XxTCRakLQ=;
        b=cz4hkAnR4JHyXMnAz32t3nvOQTsOnXU9ne3GGaU01absBxWTt9pdyAJ0hJifPmLx+h
         260cJKDUbLNclufoP5AF+FawuNw14sct92XvmyduEu5JkcfZ+3pQBrFDlNrw8rfuoZ+E
         ZCh12uKwkYP3SdnC95U2pDGMaHzFyg6Vwt5T+qaA+lW3O+ZJ5tx2XPyuIX+omuvUowMr
         //rgROVLXp387i09gS5Albvdmurdphn611cgSwJrpeStXtE8z4FCDwoJkhyFZR7+XAAP
         RHCZcOQbl8RKiKW039T5w6Zar5yVcOIpMAMlUFfuOqEjpx//1Z2acmHfIH8R27BSEJy1
         WrdQ==
X-Forwarded-Encrypted: i=1; AL+hErGky/IfgPg8dfHdH2343fQSWM7k2QBpZODXFtx7c1xgpHaFAorNtOfn8j8fUIgnJbBAiCQyopR3F+Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uFVQQceIA7vVs2PmJLK+GlwOk+fS8xbzay2DgQ286YHKj1tcUVg
	tKGrDWRigXr8NtEwREwML6tfmqsDbNhj7K7MzW3cVaYPxBrRielcjxbK
X-Gm-Gg: AZFdTZcC3+gXygwzLBCZ15Zrp7mEej93nuxuHVcuplqSRlvXsGE9j2OpOis76zlEAwY
	5j6ZFTTqf7TysqGqjP+K/4wVkoHVUe3qbiGtzoZ+jyCcc0VweTDupLhw9BxD+Y6hRgbDE+IV0FJ
	hKyrMYoBHb4OJsP0NXO/Xe4/QkibjlUyd3uDwDFYqDaxmuZ9y3EdQBwppiTzzlwINJez6CSmGK1
	dEpqog5tgWulErlX5Q5+vBhDZB4vT9hkWrBsdjAGhuqKnGTmGX95PM/5l71TOy9ftA5LSKGS9RZ
	V5EYU9cr3UjLy9UwWrgacTrcyRvA5E3yrHnPpEoOCM4a5kIlTl5q2fuZc0dOZmZ1W040Pkubg84
	kCkdojVH77DwhZZ5P7CW8B+GGyKI10q/IMYdUXFoDNffnft2gwarwU6Z/dGoa6asPpaq9WDn2ue
	yos3lAfnsSn32gEjhfb63B/dWLdub0+yEP3cIPiWpTEDoG+O04c8Ca2IFYQtJ7WEiWjYU/5u3C2
	cOuuIhggYiQUEF7/2Dkt7p6pvSJlLV1iQeI0GSTcRkpOzlN3QUML/DvRqQIH/smBjc4ivN4iYbM
	Zy3ywcKmabIZnOi0lGTIRtxburDBdmHXpXaUtqi0acUDfKAPSUsPhip3X/hXrByzpOjXsULA3OY
	hDKfALBV/QfnAAAJM0OzZDNUUtGSeVXqP01SBz8SMapVCoFLjk7XdGb2M7tXFLLzp2YNlS9VMLf
	LMVObiOZjGeVUJliSpj6NzR+u05SrqIiGjqB8VGfxSmZ1SUKyzYYWVDP05/CPNfXyc9uFriXguv
	fFOU/KCz00LAQ==
X-Received: by 2002:a17:906:5188:10b0:c59:eebb:e70c with SMTP id a640c23a62f3a-c59eebbe8d0mr67125266b.49.1797943628154;
        Tue, 22 Dec 2026 04:47:08 -0800 (PST)
Received: from [192.168.100.100] (87-205-15-91.static.ip.netia.com.pl. [87.205.15.91])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a663265sm242013466b.84.2026.12.22.04.47.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 04:47:07 -0800 (PST)
Message-ID: <33ec8288-729a-4251-aac1-b55d6ebe2b52@gmail.com>
Date: Tue, 22 Dec 2026 13:47:07 +0100
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] usb: gadget: f_mass_storage: use kern_path() and
 file_open_root()
To: Alan Stern <stern@rowland.harvard.edu>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Neill Kapron <nkapron@google.com>, linux-usb@vger.kernel.org,
 Andrzej Pietrasiewicz <andrzej.p@samsung.com>,
 Christian Brauner <brauner@kernel.org>, linux-fsdevel@vger.kernel.org,
 linux-kernel@vger.kernel.org, syzkaller-bugs@googlegroups.com,
 syzbot+da381387152f0dd8bedf@syzkaller.appspotmail.com, syzbot@lists.linux.dev
References: <20261221145516.1166281-2-krystianmkaniewski@gmail.com>
 <b7c77bd2-766c-4535-976b-08fa08af6c1c@rowland.harvard.edu>
Content-Language: en-US
From: Krystian Kaniewski <krystianmkaniewski@gmail.com>
In-Reply-To: <b7c77bd2-766c-4535-976b-08fa08af6c1c@rowland.harvard.edu>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/21/26 17:26, Alan Stern wrote:
> Why doesn't the new code also require the sb_writers lock, given that 
> it's doing basically the same thing as the old code?
The extra sb_writers lock comes from looking up the last component of
the path, not from opening the file itself. When filp_open() opens a
file with O_RDWR and the last component is not cached, the slow lookup
calls mnt_want_write(). This is the recursive lock in the report.

kern_path() resolves the path without taking that write lock. Then
file_open_root(&path, "", ...) opens the path returned by kern_path().
The empty name means there is no last component to look up, so the
mnt_want_write() call is skipped.

The same empty-name file_open_root() pattern is already used by the
open_by_handle_at() code in fs/fhandle.c and by namespacefs in
fs/nsfs.c.

The permission checks and the actual file open still happen. Only the
lookup step that caused the recursive sb_writers lock is avoided.

Thanks,
-- 
Krystian Kaniewski
