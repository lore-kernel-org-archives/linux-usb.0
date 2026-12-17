Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797519529;
	b=iPlLWtJ1y1c4slCeEijHgROyrPYgSLuK+IoonjBjQchL23RTIo37mpuyPK/ES9lVquPp
	 2gjJ8eYuY7UC714AtwIIz9xo0uPzp6YKrJQazchiHU+7zMT7vTTh07GiGDN/bRilNIaN4
	 tbj+rOEvcNOe/PiXofltHDQRFhVJNF4UaQBkNXgHOzJZwh7eeXXavRJYxm+HIPfW6tUcT
	 yCmArFgOgRq0PtJWRxuZ4OMHx8Y81bCiqYGYJcqxMFObLYy5lnWl8KfIy9ev/DhGCFySd
	 lB4HZ/ywCdNtts2tm7j62M37cxwZbenGVOHP9P/ygeR9Lt/30VsochjdCXWoOueGqCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797519529;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=mAxCEyUUyB1G+Q9L6MnOcdkgmt/m/fJladmmjcaRhZg=;
	b=TIPArM69l8xebMro7rb5edQPj00AnNmShXpolJ53xmWCPtv0oC1xdtKBdmozu4DPqIFl
	 ucBeNw507BUK4dfHa/FEuIj850bMWdnHLx0pKGemghPSCv9YNJbjq3avU660CQWFG27lO
	 DaTZ6QnzG+SZ8EjOA/SrjKUPTTNIHEPvnglbg3JNtPTT45H4zaiJDFJ6hPUYzfvlmkfNg
	 1ZPjR0d+Dp4Qg5VEhTTFfX3An4LiXfLAc3tZuhxLf08DTzdhAuUI3/d2/sETqtrEgUC0D
	 +6CaDlN7O4GOE/GuTWupPSes/eJ055moZHwP1FIL62eM+dxhBr5qPKI683Hzgy+T7ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rowland.harvard.edu;
	spf=fail smtp.mailfrom=g.harvard.edu;
	dkim=pass header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=fjeGmus3;
	arc=none smtp.remote-ip=209.85.219.49
Received: from mail-qv1-f49.google.com (mail-qv1-f49.google.com [209.85.219.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD080606A32D
	for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 14:58:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD080606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rowland.harvard.edu
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=g.harvard.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=fjeGmus3
Received: by mail-qv1-f49.google.com with SMTP id 6a1803df08f44-921cf98f9e4so3224286d6.3
        for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 06:58:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rowland.harvard.edu; s=google; t=1797519527; x=1798124327; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mAxCEyUUyB1G+Q9L6MnOcdkgmt/m/fJladmmjcaRhZg=;
        b=fjeGmus3+2efYejDZhE3Yshhlxr69nofcm8TzlQ654y78uTcxcFv21wGm0IGkJm1f1
         ysMrobFH1AHwJbeFhYgfHtzpOpwUA3aiyIlIVhr4Or5tZ5K4l4ioUggXhJyAaIdz1Iiz
         PGjMLsGKEaQyt9dGK1q/loWgnC9OE96qLJoe+80RCw4XASEYuF7KIrtcYieClvSCp/wn
         oZsEBEJNi+LF7FKvPhfr1VgEaL2ysOu7+1i0tZiym7v7cd8IJiLO5zqNiUUXS4qEmI0P
         lAKDvSVapqGJq4ZPtuK133QbB3SlCgJzmHIvNAtzqYoP+ptM0ZHj1wPeiwdmPce6Btnd
         yRSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797519527; x=1798124327;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mAxCEyUUyB1G+Q9L6MnOcdkgmt/m/fJladmmjcaRhZg=;
        b=Ca4A6t0aFh3gnjPmZ7h2JHHE2rJ1Wy1h5X+/HNBLMW0CdCLyeNKV4DQXc766tNE9xE
         MKgoN/otu39RGPZ84RHaL0WPEJAWRpoSH8raoxTQLspoqkWsOu05VpnHwwSxDV+CV6/d
         B2zMnPasAsH8HsrxZzlmxFY4Lu0sHBz0eP16RDLXkp+66O0jsLUirEcm6Xf8fU2I4LlR
         ztPFBor9rESwuQ9XPKrk2bdwtmkYQNuVG4V+pYmHmbGYFgs02IBBs7aY0m7jR/HWLRKH
         aB67qgNFBzJ9qAUP+tYY4IanymdoJa84jQrikszaQ1T+bxdiSgY4ry+5QThb07ghjVDL
         zSgQ==
X-Forwarded-Encrypted: i=1; AL+hErFAP2AOjQegRcGTBIP3f9ZqwKzd7w0tLdcDZAbhWTNznvmvHy7RFs/oT543e1KKddMAtHSwNcE8uGg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFIN9RbcgkZ/MQsbIj9KVWbe2LrjxQ20FLibcvfRvLi+MaZSoRK
	OezQNQVUT3dJlc28wgCGAz4fcri92aK18czltHkm8wl8R4BFatrKi0AKD/M2gXzR1A==
X-Gm-Gg: AZFdTZfQF00MzV+wCzB27iit2JPKWSdFWL97aQ8WnWAL0TV6tXWBvh5QH/arJNzAl4D
	x8Nc9Aj7yX6UJQfigX4jgsiuoOKG4aR8GSC80T008p0aycM5/Hl/rODigPAMTp/CYzf4Ksw/nsa
	4yr7aouqeExorCQsjaeqW/LzkERf1F9GpRgaJxcI15yCNA5zcaMkT5v+PXdP7b7MnGCzKJN5/HK
	idzkutf6PHbPE9mH3399k5vct5gqnx3w8EW5kaYM3E1fgx2WFKxPLb5DOahX02YbqDb4+0KOKU8
	TTtJYCdRClEdw4BFUUkd1nI7wvzbrgxu3HOuUaccOAZ2zm4UHwJjyFrkNZBEQhMB54LYh1FDDjU
	6XEVxchXtNcgPHDQhTPk5duz2L57deBjCatcgy0a3gnTBCOskxmddnUCq9veFs8gMRrkSZ+w45A
	25rk6LS6YsqOpM4mXXZcrm7/UvhgWnE7Y2GZtSs2I+g1H5aFJFg8eIE+5QiIkvF8iqZNWf2dFiP
	3w1jK4WcYPd2jC2m3HkGHsWH/B9Z9JTnmn7tE+hGML9fW9yL2mZxKssNyZkiHXl/ZMdfRuO0mF9
	Yn0RGeVr6sxhU3ljCEJrcQFeSMqreaGibgHVeeGZAIaq1JLHPi9yDztgHtOvJODfjXDEMC7L00Q
	+sU2n+DlCNDACUA==
X-Received: by 2002:a05:6214:5344:b0:921:91b0:b6b5 with SMTP id 6a1803df08f44-924533a6863mr36954996d6.50.1797519525665;
        Thu, 17 Dec 2026 06:58:45 -0800 (PST)
Received: from rowland.harvard.edu ([140.247.181.15])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92435841e7asm46156526d6.34.2026.12.17.06.58.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 06:58:44 -0800 (PST)
Date: Thu, 17 Dec 2026 09:58:42 -0500
From: Alan Stern <stern@rowland.harvard.edu>
To: syzbot <syzbot@kernel.org>
Cc: syzkaller-bugs@googlegroups.com,
	Krystian Kaniewski <krystianmkaniewski@gmail.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org,
	Andrzej Pietrasiewicz <andrzej.p@samsung.com>,
	linux-kernel@vger.kernel.org, syzbot@lists.linux.dev
Subject: Re: [PATCH] usb: gadget: f_mass_storage: use kern_path() and
 file_open_root()
Message-ID: <1e27dfcd-a8b0-447e-9396-6ae4add72e7d@rowland.harvard.edu>
References: <f403ecb8-069a-4a9a-b676-70d8f92c872e@mail.kernel.org>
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
In-Reply-To: <f403ecb8-069a-4a9a-b676-70d8f92c872e@mail.kernel.org>

On Thu, Dec 17, 2026 at 09:05:10AM +0000, syzbot wrote:
> From: Krystian Kaniewski <krystianmkaniewski@gmail.com>
> 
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
> file_open_root() instead of filp_open() and released with path_put(), and
> rc is explicitly set to -EINVAL if the opened file is not readable.
> 
> Fixes: ef0aa4b92cf1 ("usb: gadget: f_mass_storage: add configfs support")
> Assisted-by: Gemini:gemini-4-hydrogen Gemini:gemini-4-carbon Gemini:gemini-3.8-flash syzbot
> Reported-by: syzbot+da381387152f0dd8bedf@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=da381387152f0dd8bedf
> Link: https://syzkaller.appspot.com/ai_job?id=51bc4b0c-018c-49b6-ba27-c5a411bdae5b
> Signed-off-by: Krystian Kaniewski <krystianmkaniewski@gmail.com>
> 
> ---
> diff --git a/drivers/usb/gadget/function/storage_common.c b/drivers/usb/gadget/function/storage_common.c
> index 75831f2c7..aa0b70f7f 100644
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
> @@ -180,23 +181,38 @@ int fsg_lun_open(struct fsg_lun *curlun, const char *filename)
>  {
>  	int				ro;
>  	struct file			*filp = NULL;
> -	int				rc = -EINVAL;
> +	int				rc;
>  	struct inode			*inode = NULL;
> +	struct path			path;
>  	loff_t				size;
>  	loff_t				num_sectors;
>  	loff_t				min_sectors;
>  	unsigned int			blkbits;
>  	unsigned int			blksize;
>  
> +	rc = kern_path(filename, LOOKUP_FOLLOW, &path);
> +	if (rc) {
> +		LINFO(curlun, "unable to open backing file: %s\n", filename);
> +		return rc;
> +	}
> +
> +	inode = d_backing_inode(path.dentry);
> +	if (!S_ISREG(inode->i_mode) && !S_ISBLK(inode->i_mode)) {
> +		LINFO(curlun, "invalid file type: %s\n", filename);
> +		path_put(&path);
> +		return -EINVAL;
> +	}
> +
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
> @@ -206,10 +222,6 @@ int fsg_lun_open(struct fsg_lun *curlun, const char *filename)
>  		ro = 1;
>  
>  	inode = filp->f_mapping->host;
> -	if ((!S_ISREG(inode->i_mode) && !S_ISBLK(inode->i_mode))) {
> -		LINFO(curlun, "invalid file type: %s\n", filename);
> -		goto out;
> -	}

This leaves the driver vulnerable to a TOCTOU failure.  The first check 
of whether the file is regular or block gets made before the file is 
opened, so in between a malicious user could change it.

There's very little overhead in doing this second check.  You might as 
well keep it.

Alan Stern
