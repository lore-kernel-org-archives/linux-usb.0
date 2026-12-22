Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797953769;
	b=w/Yi9MpszwePT7Oa0NglhCBbdYor1BWoDKGIaRuCsjvd2w+/UNewD86cwf9bMg9JdKDX
	 h1oAfnrPnnYG45cUryRgb7aDgUeOZRP4Zr97CkM/H9ecG2XvdiHHIw5kVyemn59564Tc8
	 u95iS7j+v6gvnUOKOzLqK9pfFK/ybDawPhRTYSYG05i7bwajH4G3teQpCjre0hY6tCrZC
	 NQZIy7qPFWIFTiatV+IGon0ATaVwea5wxmI1jo4UrLwbrRl5wL/JrKtwVeJNocTfCPNwc
	 m7JUoMNKRL6G9govo2Vaxe8sDeXKtLLcDfv6tOb3UnE0fQodZZ/9LxBp8oMTTeahfXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797953769;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=Q6jOIz5TOi2zK6KGlo4H4khyrhYnu9aEIxDSJnTgV+A=;
	b=ddnVVN09vRpjDcuuMli2jszLjFkeAqF5l2CH2pcSdwLy/c+lVRINhrZnNW0KGXd3Ko19
	 gmQMmjOB6nLQhuei+w6BU2W8rp6BVzwdfP1PpHq6zQuwvrN58bfDJWXihxISzZiqvSCjr
	 I1sRPg08XSXFyx9oWUUUHq6dpeAAZUK09lvpukDmDz/yb6EbdRU/gRkyfUvMLtRPJB9co
	 YinzrLH922jzel7n1YMynLR5u+ZOijJkF9JgfRQhAMBIT99P5y/E4Znn6sU7sGCMEtrAu
	 5kGizUVeSeng6gUPhBaQyj7p+PlB5Oz5fGrNC3Ne+gJ4/v2cgj0bYx9FnVuHGmW3BtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rowland.harvard.edu;
	spf=fail smtp.mailfrom=g.harvard.edu;
	dkim=pass header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b="VLHD4Fy/";
	arc=none smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A174606A336
	for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 15:36:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A174606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rowland.harvard.edu
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=g.harvard.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=VLHD4Fy/
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-95157d59e0cso91991185a.2
        for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 07:36:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rowland.harvard.edu; s=google; t=1797953768; x=1798558568; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Q6jOIz5TOi2zK6KGlo4H4khyrhYnu9aEIxDSJnTgV+A=;
        b=VLHD4Fy/20tU4ZagWzUYbR197cCzLRwhWns2hcQ6GJgZsHgD3MVxEm7d/6VhcNYwTk
         gvApURaJeqRAuWoH32qG32wit8bzqpT/Rk12MdeK3xsWi+SFuwAAJAvrn2O4RfCI0+ib
         nP6XO7YM8m0FEAglw41/yAfjs17Fz6bf7HFkcTN3NbjasMtf5gb4IEOxNXWy/HqhnPmp
         6wNYW0cBg5hk0CHHPotf9bGaCJ8Fhme9sdDZpc6BEIQA2n77CAfRQZo75RsSTiN5qTJ7
         H1323ydafoEPLdjNYxAEaYT+X2Ij6SAzfhPShHwGZuUM2m+UkhV0ua8oo2wLLMU799/F
         l28g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797953768; x=1798558568;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q6jOIz5TOi2zK6KGlo4H4khyrhYnu9aEIxDSJnTgV+A=;
        b=Hq9V4W5qF27N8PCYNb5lSiw50Thl6kG77c1EmvhkkIT4RZLoSZaGD1lL/o178cogTk
         5VP2pkI5fHA2t+t6/GVgzbXvoP9qnd9clVipC/kgXKNteYWFRycxaqx8MoJPWdG5MGD1
         Fq953Ra9RHEa4fsQjqmwepLKY9YBYLwO3R5BvSvY6jqIXBkCStD3iITsOkxjJ6EC9gFF
         G+X4CiL8ic2LnUgHNYKppbsnEVR1M3W3Tccm784KIy+dSnKVdqM2BU8cwGzervUlb77F
         d3RxAZqeULGyL4zd7NFiORK2rNFCjIeZYMCkVlQayYwaQZBiQCfqI3PkdQn6EgAKscrE
         s3Ww==
X-Forwarded-Encrypted: i=1; AL+hErG8aGqS3GgMuGD9884e4efSItmZVL1A6//5tPlvlG3T9n23ZFfJBpqc127bLoJeG0wygVV6KbfguHI=@vger.kernel.org
X-Gm-Message-State: AB4q+uE9A30P3FE0aaIpcCkoG5kTOHVEKhD16CrT5jIvwddtCoNE5qQ3
	252KSGge6DakGVqCI+vBTZ4lK+/eAq5LY8zn5AzgEmVJfANHO/ymqM4A/bESiIAuEg==
X-Gm-Gg: AZFdTZcVWac7fU5t+qlOkd9NiBrrOIXaz1qeSY2Ax3eSet0Wb7W0xmadYwPwDAyUJ3N
	G0HVLwJSC2AaLD0lR8EGZQCatV8J8spp/taubJhHi3KpNy2skdEHRdSbc+Tq/ojIcpghflDIBMx
	7gy5Ml7QEgfbDNEFdtZ0MU9N3IA/EVySDYWQN9s3pZm8PGp4Ppmb5/6mYiintdGkvB9w8GMYmsj
	cqmhoZcphSGvjSfSdNHj3WPEt8x85J9ZpiuapMK2EezGi3UsHEDhoOm/omnbjfA0tBYhN9oBTCt
	3/VmR0tg0gCftunGazRfjrtgcAvexII+cXLyEQgWcxzvCe0t1gvMDX0pXlEO+DlovxVE+Llu73u
	BaVkWq0iSaZstszH8fvPbo4VNHXfXwOU1ENlEdJgVpt6QJVZuphOSIOqLtUSWhQRVdBKFaa4m6n
	PGRMr/AmQvEj5HvAmSmncNVr0pCgB/6ySfJ2VGqCxy0EP3FIrtw+wvqhb2J+F26Spw8ASta+b8t
	/xmEQFpB+yYymfvnJQNupUqMMwcjpwmxAdrPJwcPUQ0K0+wByTEe1D/Ia432JjeSZhUUFPiqLys
	Y18v7klNfdE+YB5fxKVi56BmladIwFnGTg64+xDwUUkvr2vaLBM=
X-Received: by 2002:a05:620a:410c:b0:947:9410:f076 with SMTP id af79cd13be357-9562be1223cmr436522885a.55.1797953768270;
        Tue, 22 Dec 2026 07:36:08 -0800 (PST)
Received: from rowland.harvard.edu ([2601:19b:d00:161a::9a34])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-9529c19192dsm732919885a.33.2026.12.22.07.36.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 07:36:07 -0800 (PST)
Date: Tue, 22 Dec 2026 10:36:05 -0500
From: Alan Stern <stern@rowland.harvard.edu>
To: Krystian Kaniewski <krystianmkaniewski@gmail.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Neill Kapron <nkapron@google.com>, linux-usb@vger.kernel.org,
	Andrzej Pietrasiewicz <andrzej.p@samsung.com>,
	Christian Brauner <brauner@kernel.org>,
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org,
	syzkaller-bugs@googlegroups.com,
	syzbot+da381387152f0dd8bedf@syzkaller.appspotmail.com,
	syzbot@lists.linux.dev
Subject: Re: [PATCH v2] usb: gadget: f_mass_storage: use kern_path() and
 file_open_root()
Message-ID: <b2f6dc55-7c79-4d46-8c1a-e94c41cca331@rowland.harvard.edu>
References: <20261221145516.1166281-2-krystianmkaniewski@gmail.com>
 <b7c77bd2-766c-4535-976b-08fa08af6c1c@rowland.harvard.edu>
 <33ec8288-729a-4251-aac1-b55d6ebe2b52@gmail.com>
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
In-Reply-To: <33ec8288-729a-4251-aac1-b55d6ebe2b52@gmail.com>

On Tue, Dec 22, 2026 at 01:47:07PM +0100, Krystian Kaniewski wrote:
> On 12/21/26 17:26, Alan Stern wrote:
> > Why doesn't the new code also require the sb_writers lock, given that 
> > it's doing basically the same thing as the old code?
> The extra sb_writers lock comes from looking up the last component of
> the path, not from opening the file itself. When filp_open() opens a
> file with O_RDWR and the last component is not cached, the slow lookup
> calls mnt_want_write(). This is the recursive lock in the report.
> 
> kern_path() resolves the path without taking that write lock. Then
> file_open_root(&path, "", ...) opens the path returned by kern_path().
> The empty name means there is no last component to look up, so the
> mnt_want_write() call is skipped.

I have to wonder why the lookups in filp_open() and kern_path() behave 
so differently, even though they do pretty much the same thing.  This 
seems like something that should be fixed in the VFS subsystem (although 
I don't know anything about how it works so my feeling doesn't count for 
much).

> The same empty-name file_open_root() pattern is already used by the
> open_by_handle_at() code in fs/fhandle.c and by namespacefs in
> fs/nsfs.c.
> 
> The permission checks and the actual file open still happen. Only the
> lookup step that caused the recursive sb_writers lock is avoided.

Okay, that's fine.  Please resubmit the patch, including this 
explanation of how it works in the patch description.  Also, add a very 
brief comment in the code, explaining why the two-step lookup and open 
is needed (i.e., to avoid locking problems if the file being opened is 
in the same configfs filesystem as the parameter file).

Alan Stern
