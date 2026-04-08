# Portfolio Showcase

A modern, full-stack portfolio showcase application built with Vue 3, TypeScript, and Supabase.

## 🚀 Features

- **Modern Frontend**: Vue 3 + TypeScript + Element Plus
- **Real Database**: Supabase (PostgreSQL) with Row Level Security
- **Serverless Backend**: Vercel + Supabase Functions
- **Responsive Design**: Mobile-first, fully responsive UI
- **Interactive Features**: Like, favorite, comment without login
- **Admin Panel**: Secure content management interface
- **Advanced Search**: Filter by tags, technologies, popularity
- **Analytics**: Track views, likes, favorites

## 📁 Project Structure

```
portfolio-project/
├── frontend/                 # Vue 3 frontend application
│   ├── src/
│   │   ├── components/      # Reusable Vue components
│   │   ├── views/          # Page components
│   │   ├── types/          # TypeScript definitions
│   │   ├── router/         # Vue Router configuration
│   │   └── assets/         # Styles and static assets
│   ├── public/             # Static files
│   └── package.json        # Frontend dependencies
├── backend/                # Node.js/Express API server
│   ├── index.js           # Main server file
│   └── package.json       # Backend dependencies
├── supabase/              # Supabase configuration
│   ├── schema.sql         # Database schema
│   ├── sample-data.sql    # Sample data
│   └── config.js          # Supabase config
└── scripts/               # Utility scripts
```

## 🛠️ Tech Stack

### Frontend
- **Vue 3** - Progressive JavaScript framework
- **TypeScript** - Type safety and better developer experience
- **Element Plus** - UI component library
- **Vite** - Next-generation frontend tooling
- **Vue Router** - Client-side routing
- **Pinia** - State management

### Backend & Database
- **Supabase** - Open source Firebase alternative
- **PostgreSQL** - Powerful relational database
- **Row Level Security** - Database-level security policies
- **RESTful API** - Standard API design

### Deployment
- **Vercel** - Frontend hosting
- **Supabase** - Backend and database hosting
- **GitHub Actions** - CI/CD pipeline

## 🚀 Quick Start

### Prerequisites
- Node.js 18+ and npm
- Git
- Supabase account (free tier available)

### 1. Clone the Repository
```bash
git clone <repository-url>
cd portfolio-project
```

### 2. Set Up Supabase
1. Create a new project at [supabase.com](https://supabase.com)
2. Run the SQL from `supabase/schema.sql` in the SQL editor
3. Run `supabase/sample-data.sql` to populate with sample data
4. Get your project URL and anon key from Settings > API

### 3. Configure Environment Variables
```bash
cd frontend
cp .env.example .env.local
# Edit .env.local with your Supabase credentials
```

### 4. Install Dependencies
```bash
# Frontend
cd frontend
npm install

# Backend (optional)
cd ../backend
npm install
```

### 5. Run Development Servers
```bash
# Frontend (in frontend directory)
npm run dev

# Backend (in backend directory, optional)
npm start
```

### 6. Open in Browser
- Frontend: http://localhost:5173
- Backend API: http://localhost:3001

## 📦 Deployment

### Deploy to Vercel
1. Push your code to GitHub
2. Import project in Vercel
3. Add environment variables in Vercel dashboard
4. Deploy!

### Deploy to Supabase
1. Connect your GitHub repository to Supabase
2. Enable database migrations
3. Deploy Edge Functions if needed

## 🔧 Configuration

### Environment Variables
See `.env.example` for all available variables.

### Database Schema
Modify `supabase/schema.sql` to change the database structure.

### UI Customization
- Colors: Edit CSS variables in `src/assets/main.css`
- Components: Modify Element Plus theme or create custom components
- Layout: Update components in `src/components/`

## 📚 API Documentation

### Works Endpoints
```
GET    /api/works           # List works with pagination
GET    /api/works/:slug     # Get single work
POST   /api/works           # Create work (admin)
PUT    /api/works/:id       # Update work (admin)
DELETE /api/works/:id       # Delete work (admin)
```

### Interaction Endpoints
```
POST   /api/works/:id/like      # Like a work
POST   /api/works/:id/favorite  # Favorite a work
POST   /api/works/:id/comment   # Add comment
GET    /api/works/:id/comments  # Get comments
```

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch
3. Commit your changes
4. Push to the branch
5. Open a Pull Request

## 📄 License

MIT License - see LICENSE file for details.

## 🙏 Acknowledgments

- [Vue.js](https://vuejs.org/) - The Progressive JavaScript Framework
- [Supabase](https://supabase.com/) - Open source Firebase alternative
- [Element Plus](https://element-plus.org/) - Vue 3 UI library
- [Vercel](https://vercel.com/) - Frontend cloud platform

## 📞 Support

For issues and questions:
1. Check the [GitHub Issues](https://github.com/yourusername/portfolio-showcase/issues)
2. Create a new issue with detailed information

---

Built with ❤️ using modern web technologies