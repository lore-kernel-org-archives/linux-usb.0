Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797870388;
	b=HERZXQ/Wto5pjC5G/EpO16ptczR/phZFB4lFiads2lh8W061i9gmreIzQ5kCvQfGhZsJ
	 pzi6nOhxoWwGiABURCYYoOa1h9JvrOU1kXwz/RW8V7sRLLgoK2B0DIBrjD02J5NxtMhsg
	 rhMyT/pmjG2V72+1QFLp6mztLR5Bpnvzy5c4bs+wBfLj3Qmg9fufVxTHZ42UK41qv4Xid
	 e3wuAMDssFlxG3dbKMO5bIB03f3V9K0a1656tTZCphBvXOoc2+geHIm7je3ymBlU5J40J
	 tVbXUeEPaewS681/DuqH2hqxb9F4Z10nH/JUZkaK8eB9BbySzfHVd6K76xyJogoQiMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797870388;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=f+k7dZ4s1baByZQeB0Abz1V5buIeHZEaLOxf+Ip8ns4=;
	b=PUVwNJ/RwUGubrBIjEoEUfR/J+zd7TR3Uh5zWKpe43RdlvL+1irj3oLtm1+Zre9Cc43G
	 y3DNREXauXQGnap5Qe8/kktajMnZChC7xW8e0bF2JVHiU1AeM5HiI5kYweCIxmHrrDeRm
	 9wYYpWbHkMya9zCoI79X0EILrptAI0MykFc20vpl+4w9zJL8AUPwgKxubej698yBWjeab
	 K4JipFIShn/mpO8ATNbfgc+Je3wIi+AzKN4KwYVlA6uD2qV+j6+o3iVRneRCJStv396do
	 U4TxgBAPcti06SFCufKr3gljMMK1IPB3DUDe8FkvfeZv9qSyrRa3mjw2D0+03vJthyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rowland.harvard.edu;
	spf=fail smtp.mailfrom=g.harvard.edu;
	dkim=pass header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=Mx4DlfI0;
	arc=none smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3F9E606A333
	for <linux-usb@vger.kernel.org>; Mon, 21 Dec 2026 16:26:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3F9E606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rowland.harvard.edu
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=g.harvard.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=Mx4DlfI0
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-94c71ef500aso338311685a.2
        for <linux-usb@vger.kernel.org>; Mon, 21 Dec 2026 08:26:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rowland.harvard.edu; s=google; t=1797870387; x=1798475187; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=f+k7dZ4s1baByZQeB0Abz1V5buIeHZEaLOxf+Ip8ns4=;
        b=Mx4DlfI0s4kigVqeK0HUXN/9xbARWjqlxexsMi9wUpuzNpWH+mRtahh3CA0ftxqOoU
         PXR2V9ZFJMk80Qdza1FR7ulrFN560s6OGUBBySL5GO5rnl9zuQfI/iy+rvbw1lNs15j6
         2+Voos0BmC5+CMwFw0x9Fd5KFvKFgCumyTAuDKT8ed4Elmw8fKAAQ1u0M5deIqQeTJ98
         owBYTk/1yh7DJZBEQZtpnz/vBk7IflJHAYDgcCeBjcM3spcU1CUn58oD2xGTU1w5uy2Q
         uBPKAyL+J5GAf7wE3met1+3rHHuQd3/B+REAgcINvfm7zjFLr2bbY7HuNXDKrwhk3HJw
         ty/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797870387; x=1798475187;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f+k7dZ4s1baByZQeB0Abz1V5buIeHZEaLOxf+Ip8ns4=;
        b=LK5uRQ3a0zx1EW9n6M8LauKLiG8OGvPf8aj+qUMkblakiYdMJjUuhHB+obK+vXofVN
         v8XkO3jlA844tMPQdeHVtxgHnpbcDqdqM1OS9MvEKvz+Xo91yXj9JHDwWATPMRoK6ZnD
         g+VlWBUK/yqpO/OJwpxFKJjIenph6qug5Yz3wzxKeO5wTc1hkcHuYqe7vFYcqa51PJ2D
         UN7ILv7ecdKMAGMIjebPAYO+PkYtxJ/+mdVtS0pdjfH3gc2IUVfHgRgciDcsazk6+hnS
         4iSFlYV767os2/c8HpRU+XHfNTDvqOpejBVf16rTEB2fjOwM9G8cFiPzKb3M4dDjohRe
         V3bg==
X-Forwarded-Encrypted: i=1; AL+hErHmCx95xveBdWQrn4s5bemrDC404km0527HXXwrrEHKJj0Ra2VewO1+IXxqmQ7wf0VsvYMGDQvjv+A=@vger.kernel.org
X-Gm-Message-State: AB4q+uH6Zh5NstmkD8dIzOlzxy2XyxQKSyiH14UOXJXJgb8DEcdMuHAm
	kAKLXqtjRmTpkqS5hj7HU8/QbwMPZkiHX692kAgbGby/Iepn21MwgMHmCcnOWA4+xw==
X-Gm-Gg: AZFdTZcbYpybPX+eegKfz1N0KxgQIkwmHZ2gjZg4w++w4iWicTYiWAHoq1yArla6B4V
	MEhTy8P1llY48qEURZFLvGz4DR56gNRnhCMMGPYK5MPjfCIpA/IWhhwrXe/9BgRGkubFttnOOLt
	3+cAPGYu6XyBbjyW1A3BQNO3+NqS6R/QoVRsNxuiAYZCjN1h/qmtlycsaFrMuMVG+pMvGCnIhAK
	glA6qF1OEhW1vXUsvqMJ91v15FoQrnYymUP+JYpK0P68ia0GbhvzRcfBN9nrbRzpfT8Pd0X3Xo+
	wIWfR7vfrU93Geey6BrafJsD+PmVzFnoAZaMIykRYE4VBwyxfkDtr5xllQYzLsK8R+ZoXkDoAtA
	laXIvd/+r+fBsiS7uUjvYa8Dp84MD3u85Zxbd6UAP5Th/SKJZRjBmLPUN/GWsbU9dF1kCjQX51U
	eXwQhXNkPjnOQ9kwh9OIedM3krdLIjjo97escrtzwdsQPQ0/jv4v/M4SydUbWIo4XC2L6LfgCs4
	fn7YkicxILFeTr/jPNrq8lRZM4Z9ng6Pxa3Z321tbshdRUQjezKJXBanxyfqDcXZDzQegLIYw/B
	R27U6Xswq2GPOuCmUZdTOAKiHv1LtdhfbMXIacl8jlvDIR9shnl0ohwCFIOaH+lBgrIEoXpBH/Y
	wtjgYaDtx0ExjurKhLw==
X-Received: by 2002:a05:620a:414f:b0:94a:c232:5bf3 with SMTP id af79cd13be357-951dd4bc941mr1482786285a.48.1797870386452;
        Mon, 21 Dec 2026 08:26:26 -0800 (PST)
Received: from rowland.harvard.edu ([2607:fb60:1011:2006:2008:aeb7:73d7:d8ff])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-9527177d31bsm511601485a.9.2026.12.21.08.26.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:26:25 -0800 (PST)
Date: Mon, 21 Dec 2026 11:26:23 -0500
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
Message-ID: <b7c77bd2-766c-4535-976b-08fa08af6c1c@rowland.harvard.edu>
References: <20261221145516.1166281-2-krystianmkaniewski@gmail.com>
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
In-Reply-To: <20261221145516.1166281-2-krystianmkaniewski@gmail.com>

On Mon, Dec 21, 2026 at 03:55:14PM +0100, Krystian Kaniewski wrote:
> When a user writes a file path to a configfs attribute (such as the
> lun.0/file attribute of the USB mass storage gadget) and the path resolves
> to the same configfs filesystem, lockdep reports a recursive acquisition of
> the sb_writers lock on the same superblock. Because configfs attributes are
> regular files, vfs_write() acquires sb_writers via file_start_write() for
> the configfs superblock before invoking the store handler. The call chain
> vfs_write() into configfs_write_iter(), fsg_store_file(), fsg_lun_open(),
> filp_open(), and mnt_want_write() then attempts to acquire sb_writers again
> on the same superblock. Because configfs and sysfs cannot be frozen, this
> report is a lockdep violation rather than an actual hang.
> 
> Fix this in fsg_lun_open() by resolving the filename up front with
> kern_path() and validating that the target inode is a regular file or block
> device before opening it. The resolved path is then opened with
> file_open_root() instead of filp_open() and released with path_put(). The
> type check of the opened file is kept as before.
> 
> Fixes: ef0aa4b92cf1 ("usb: gadget: f_mass_storage: add configfs support")
> Assisted-by: Gemini:gemini-4-hydrogen Gemini:gemini-4-carbon Gemini:gemini-3.8-flash syzbot
> Reported-by: syzbot+da381387152f0dd8bedf@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=da381387152f0dd8bedf
> Link: https://syzkaller.appspot.com/ai_job?id=51bc4b0c-018c-49b6-ba27-c5a411bdae5b
> Signed-off-by: Krystian Kaniewski <krystianmkaniewski@gmail.com>
> ---

I don't understand how this change improves the locking situation.  The 
original code called filp_open(), which has to go through the steps of 
resolving the filename and opening the file, requiring the sb_writers 
lock.  Your new code splits these two steps into kern_path() and 
file_open_root(), but the same operations as before are carried out.  

Why doesn't the new code also require the sb_writers lock, given that 
it's doing basically the same thing as the old code?

Alan Stern

> Changes in v2:
> - Restore the file type check after opening the backing file, as requested
>   by Alan Stern.
> - Keep rc initialized to -EINVAL and use a separate variable for the
>   kern_path() error.
> 
> v1: https://lore.kernel.org/all/f403ecb8-069a-4a9a-b676-70d8f92c872e@mail.kernel.org/
> 
>  drivers/usb/gadget/function/storage_common.c | 21 ++++++++++++++++++--
>  1 file changed, 19 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/usb/gadget/function/storage_common.c b/drivers/usb/gadget/function/storage_common.c
> index f026cb714ee1..4251108e5109 100644
> --- a/drivers/usb/gadget/function/storage_common.c
> +++ b/drivers/usb/gadget/function/storage_common.c
> @@ -24,6 +24,7 @@
>  #include <linux/file.h>
>  #include <linux/fs.h>
>  #include <linux/kstrtox.h>
> +#include <linux/namei.h>
>  #include <linux/usb/composite.h>
>  
>  #include "storage_common.h"
> @@ -182,21 +183,37 @@ int fsg_lun_open(struct fsg_lun *curlun, const char *filename)
>  	struct file			*filp = NULL;
>  	int				rc = -EINVAL;
>  	struct inode			*inode = NULL;
> +	struct path			path;
>  	loff_t				size;
>  	loff_t				num_sectors;
>  	loff_t				min_sectors;
>  	unsigned int			blkbits;
>  	unsigned int			blksize;
> +	int				err;
> +
> +	err = kern_path(filename, LOOKUP_FOLLOW, &path);
> +	if (err) {
> +		LINFO(curlun, "unable to open backing file: %s\n", filename);
> +		return err;
> +	}
> +
> +	inode = d_backing_inode(path.dentry);
> +	if (!S_ISREG(inode->i_mode) && !S_ISBLK(inode->i_mode)) {
> +		LINFO(curlun, "invalid file type: %s\n", filename);
> +		path_put(&path);
> +		return -EINVAL;
> +	}
>  
>  	/* R/W if we can, R/O if we must */
>  	ro = curlun->initially_ro;
>  	if (!ro) {
> -		filp = filp_open(filename, O_RDWR | O_LARGEFILE, 0);
> +		filp = file_open_root(&path, "", O_RDWR | O_LARGEFILE, 0);
>  		if (PTR_ERR(filp) == -EROFS || PTR_ERR(filp) == -EACCES)
>  			ro = 1;
>  	}
>  	if (ro)
> -		filp = filp_open(filename, O_RDONLY | O_LARGEFILE, 0);
> +		filp = file_open_root(&path, "", O_RDONLY | O_LARGEFILE, 0);
> +	path_put(&path);
>  	if (IS_ERR(filp)) {
>  		LINFO(curlun, "unable to open backing file: %s\n", filename);
>  		return PTR_ERR(filp);
> 
> base-commit: 190437dbf86ed6ae20b8d57d45f9c559c49abfe9
> -- 
> 2.53.0
> 
