Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798042798;
	b=Brzii314FKMS9Wh6+Z/dJw3RqxEC8vIzLIbMKuuqKeXNynaWxyjPXCHWPzKUm7Xr4eTx
	 Wy1zw7DkhucBxtUquVnA3aZYgAb7L7kfADlmBaqAPHmVJDfYAaUjZaQm4yWYy0vF0i/3x
	 q24VhipkveJFmdib97vUSrq8MhFTIA/rodOehuxWaXfHlqQ6UvApkzj4JH1WfLEHnjUKi
	 dV/jsBPlGA3i+50A+Wx8GZ+gnLlWYgZqJo97jM13EgAWXNPyFElJZKhaxxGNsDMTYQKJ8
	 WipKAcmVPZuEou/ifVC29vEBPI3WSrj7hHEplVUE6WMdICJ0In6L9Y/b51KEOQfcJWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798042798;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=ygbM6FgIBmVJBv+jTDTx7I3SgJAU1Nz6sy1jHqRmZOc=;
	b=HNh2aptUqCNg11CBYnPZQZUBb9ZCAWWqkzCqMYSVWXvEQjh+Jo7Zmvf6JQY07KIIY4QS
	 uE57z5WSfThRzV0oyBK3qXBcwDMk92qgIKykL612njRqxgH6tA3kHww1ywsnQkr2ice3s
	 +A42IAWYiQsuslVsjp6m1vZAUOdMobHJXV08ZJrw8i5yY0Z70Fkt0ufAwqHBbceXmefnS
	 y7yXY9JZwuTPfFFKKkIWhPgO9u3uWf6zs7892uwpcru839JMTiqK2Lx+5HO0BlAH5j48c
	 Q6UtPG41tqshv2rW2/6gFtKUr563C1pnJz7lA5s+fJcSdMligZNP9avQ4fxQ551iUtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rowland.harvard.edu;
	spf=fail smtp.mailfrom=g.harvard.edu;
	dkim=pass header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=kOIszSZJ;
	arc=none smtp.remote-ip=209.85.222.180
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30112606A333
	for <linux-usb@vger.kernel.org>; Wed, 23 Dec 2026 16:19:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30112606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rowland.harvard.edu
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=g.harvard.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=kOIszSZJ
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-9528b562a48so208595185a.1
        for <linux-usb@vger.kernel.org>; Wed, 23 Dec 2026 08:19:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rowland.harvard.edu; s=google; t=1798042796; x=1798647596; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ygbM6FgIBmVJBv+jTDTx7I3SgJAU1Nz6sy1jHqRmZOc=;
        b=kOIszSZJg9nGoB7fxHkpuBeNYrYUrR2a7JrUKyEzdrd/KvfbNwSDVrkWOMRBc23Dgp
         LqNjdL5UyTuG+4s+tSsFP3DWO00CU4gomKQsgdhqVUF9inAFwW0jgkFa9PctWHzDlWJD
         WAU6P2HlCpr16OmM1hQXlSy3hWM7O08hmDZMmcuGf66ttNBozv0xagaAQg4/Wq6SwNlg
         TImt4OLXLvHqmsPyvE7baFFUJTs8MLQkE50sbUIzoC0SXTDTCXWS1e2UOE1SsQR0h0fB
         ZonijyZzTpJEpMmApVHk+vmq7h9LEBzd8Xk1mSTaOwVd9zyUuS48cVyYglp5keakB+Lo
         JZmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798042796; x=1798647596;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ygbM6FgIBmVJBv+jTDTx7I3SgJAU1Nz6sy1jHqRmZOc=;
        b=d/xkApDXV2OTzz2FulbpVMM2EXGhOshOKvCkXcv529OPDJtiQAJ3eZ5BD1O9MTIv9i
         SsiZIwxpgT3j1lZlBEp5ll65v/LdPWpSjAkbliVeDZ9r4MxIlWgSZwdcdRmBW6waxyfA
         7haT8NDjFoI8qkjsXlhxE+FKdBpt6G2JpWBrNpJlGwZOuCqZH3I4s2ERzSH+pWLID+0R
         RTdyKeyuUMBgi/+OzVv6r4Wdgct6KyqDpK0FALoAFoPSS1Dd8f4/IUakSlVobOHC2gKD
         yZuHFgSGE8FurqdY2WTmuGi51fdtNXDOEz/CsmpnaTezwCAJdlabBsFokOE6RAS/7AfB
         EYQw==
X-Forwarded-Encrypted: i=1; AL+hErGDFc5fTaG03Weyz8Re8l/zElop09kIqK8wGY5LjdJUIm6BrPfK8zOQbn6HOeBvlNxWAD16iJ7le9U=@vger.kernel.org
X-Gm-Message-State: AB4q+uE7p2CneDwH7FYbSmBTCDMrNXHF2kY1uh0CPyUcv/yrx+pIQUr6
	UBLc9zcDtbPUiL2KxlrPGC1e2YIfeWI4RDG24+Cd5nJEUvHAD034K0qtfLGhjtfcTg==
X-Gm-Gg: AZFdTZfH/7HMxDgMj9oaS47xd9pF3pfSTQcRgL0cOrsJUIO7kteq1DzU3kFankbuHM7
	6OcN9r7w16Nl8TUWPDvHK1iVLaT4QtGalnv74jXjxn90JZe08EmPyL1UsIML/STBY/M/5eJBnIy
	GpX0Gaa9mBTAfj8iwGnnKUX5eSddDmOR1hw/YQPOxhNuRylba2heD7B/pO+QWJTBKpUO4iSJ3O4
	38NmvUPDYtIvRR7JL0tTogLNz0I7rtcYROXkrLwLkZaXnSo8LOputMSm9pO72i5RWnAeLPKQboh
	3/QJKBL2+Oc/+xV7bFxZ8diozGB7ihCFhaM5v83MwY5ZRLzjc/1e8QBhvA8xPHjlYwkoq7x3jsQ
	5IAzj+wybtQ7MaqsfKyN4Y7S2wFI5r2kRFWRAX60ajYqCD0WkQkjUFRMh+3XP99sCgnFBRblIMN
	k+jMl8l5pSZMVYOofL0CVcLTcz46UFDz9Tc/QKF+elj5ulW7g2tSjotSgPbyEKij+eYQmgdLlJz
	1v9P3+yJ555lioaFZuP+PApp6s2pjs08RLRhghE2fTuxc8nEcCZlhVOUF5WzqAl9JZP9mpzmF8B
	ltL1n0dFmLpp+IJdq1ZF1bQET+mgKzpRBTrEaNL/4OGeHvY7YZR5Di/W1GsfNSGhUWlk
X-Received: by 2002:a05:620a:448f:b0:93e:e376:9b1d with SMTP id af79cd13be357-95628aace84mr1026845885a.9.1798042795968;
        Wed, 23 Dec 2026 08:19:55 -0800 (PST)
Received: from rowland.harvard.edu ([140.247.181.15])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-953725c0feasm876091285a.38.2026.12.23.08.19.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 08:19:55 -0800 (PST)
Date: Wed, 23 Dec 2026 11:19:53 -0500
From: Alan Stern <stern@rowland.harvard.edu>
To: Krystian Kaniewski <krystianmkaniewski@gmail.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Neill Kapron <nkapron@google.com>, linux-usb@vger.kernel.org,
	Christian Brauner <brauner@kernel.org>,
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org,
	syzkaller-bugs@googlegroups.com,
	syzbot+da381387152f0dd8bedf@syzkaller.appspotmail.com,
	syzbot@lists.linux.dev, syzbot@syzkaller.appspotmail.com
Subject: Re: [PATCH v3] usb: gadget: f_mass_storage: use kern_path() and
 file_open_root()
Message-ID: <2cef82d3-5aa4-4d63-aa59-7ac668aa8537@rowland.harvard.edu>
References: <20261223150726.2436905-2-krystianmkaniewski@gmail.com>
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
In-Reply-To: <20261223150726.2436905-2-krystianmkaniewski@gmail.com>

On Wed, Dec 23, 2026 at 04:07:24PM +0100, Krystian Kaniewski wrote:
> When a user writes a file path to a configfs attribute such as
> lun.0/file and the path resolves to the same configfs filesystem,
> lockdep reports a recursive acquisition of the sb_writers lock on the
> same superblock. Configfs attributes are regular files, so vfs_write()
> acquires sb_writers through file_start_write() before invoking the store
> handler. The path through configfs_write_iter(), fsg_store_file(),
> fsg_lun_open(), filp_open(), and mnt_want_write() then tries to acquire
> sb_writers again. Configfs and sysfs cannot be frozen, so this is a
> lockdep violation rather than an actual hang.
> 
> The extra write access comes from the last-component lookup done by
> filp_open(). For an O_RDWR open with an uncached final component, the
> slow lookup calls mnt_want_write(). This recurses into sb_writers when
> the backing file is on the same configfs superblock as the attribute
> being written.
> 
> Resolve the whole path first with kern_path(). Then pass the resolved
> path to file_open_root() with an empty name. The empty name opens the
> resolved dentry without another last-component lookup, so the
> mnt_want_write() path is not entered. Permission checks and the actual
> file open still run.
> 
> Validate that the resolved inode is a regular file or block device
> before opening it. Keep the existing check of the opened file and
> release the resolved path after the open attempt.
> 
> Fixes: ef0aa4b92cf1 ("usb: gadget: f_mass_storage: add configfs support")
> Assisted-by: Gemini:gemini-4-hydrogen Gemini:gemini-4-carbon Gemini:gemini-3.8-flash syzbot
> Reported-by: syzbot+da381387152f0dd8bedf@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=da381387152f0dd8bedf
> Link: https://syzkaller.appspot.com/ai_job?id=51bc4b0c-018c-49b6-ba27-c5a411bdae5b
> Link: https://lore.kernel.org/r/b2f6dc55-7c79-4d46-8c1a-e94c41cca331@rowland.harvard.edu
> Tested-by: syzbot@syzkaller.appspotmail.com
> Signed-off-by: Krystian Kaniewski <krystianmkaniewski@gmail.com>
> ---

Acked-by: Alan Stern <stern@rowland.harvard.edu>

By the way, do you know why the slow lookup path of filp_open() calls 
mnt_want_write()?  It can't be specifically because of the O_RDWR 
setting, since file_open_root() doesn't call mnt_want_write() even 
though it gets the same O_RDWR flag.

And if you don't know the answer, can you suggest someone else to ask?

Alan Stern

> Changes in v3:
> - Explain why separating path lookup from open avoids recursive
>   sb_writers locking.
> - Add a comment describing the same-configfs locking constraint.
> 
> Changes in v2:
> - Restore the file type check after opening the backing file, as requested
>   by Alan Stern.
> - Keep rc initialized to -EINVAL and use a separate variable for the
>   kern_path() error.
> 
> v2: https://lore.kernel.org/all/20261221145516.1166281-2-krystianmkaniewski@gmail.com/
> v1: https://lore.kernel.org/all/f403ecb8-069a-4a9a-b676-70d8f92c872e@mail.kernel.org/
> 
>  drivers/usb/gadget/function/storage_common.c | 25 ++++++++++++++++++--
>  1 file changed, 23 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/usb/gadget/function/storage_common.c b/drivers/usb/gadget/function/storage_common.c
> index f026cb714ee1..4beabb10b44d 100644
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
> @@ -182,21 +183,41 @@ int fsg_lun_open(struct fsg_lun *curlun, const char *filename)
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
> +	/*
> +	 * Split lookup and open to avoid recursive sb_writers locking for
> +	 * a backing file on the same configfs filesystem as this attribute.
> +	 */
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
